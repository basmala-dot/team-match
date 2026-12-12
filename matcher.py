import json, random
from collections import Counter

DEFAULT_WEIGHTS={"roles":.30,"skills":.25,"overlap":.25,"interest":.10,"experience":.10}

def profile_dict(user):
    p=user.profile
    return {"id":user.id,"name":user.name,"role":p.preferred_role if p else "Generalist",
            "experience":p.experience if p else 1,
            "skills":json.loads(p.skills) if p else {},
            "availability":json.loads(p.availability) if p else [],
            "interests":json.loads(p.interests) if p else []}

def score_team(members, roles, skills, weights):
    if not members: return 0,{}
    role_cov=sum(any(m["role"].lower()==r.lower() for m in members) for r in roles)/max(1,len(roles))
    skill_cov=sum(any(m["skills"].get(s,0)>=3 for m in members) for s in skills)/max(1,len(skills))
    shared=set(members[0]["availability"])
    for m in members[1:]: shared &= set(m["availability"])
    overlap=min(1,len(shared)/6)
    pairs=[]
    for i,a in enumerate(members):
        for b in members[i+1:]:
            aa=set(a["interests"]); bb=set(b["interests"])
            pairs.append(len(aa&bb)/max(1,len(aa|bb)))
    interest=sum(pairs)/len(pairs) if pairs else 1
    exp=1-(max([m["experience"] for m in members])-min([m["experience"] for m in members]))/4
    parts={"roles":role_cov,"skills":skill_cov,"overlap":overlap,"interest":interest,"experience":max(0,exp)}
    total=sum(parts[k]*weights.get(k,DEFAULT_WEIGHTS[k]) for k in parts)
    return round(total*100,1),parts

def generate(users, course, seed=42):
    rng=random.Random(seed)
    members=[profile_dict(u) for u in users]
    roles=json.loads(course.required_roles); skills=json.loads(course.required_skills)
    weights=json.loads(course.weights)
    rng.shuffle(members)
    # Greedy role-first assignment; then deterministic local search swaps.
    n=max(1,(len(members)+course.team_size-1)//course.team_size)
    teams=[[] for _ in range(n)]
    remaining=members[:]
    for role in roles:
        candidates=[m for m in remaining if m["role"].lower()==role.lower()]
        if candidates:
            chosen=candidates[0]; idx=min(range(n),key=lambda i:len(teams[i]))
            if len(teams[idx])<course.team_size: teams[idx].append(chosen); remaining.remove(chosen)
    for m in remaining:
        idx=min(range(n),key=lambda i:(len(teams[i]),-score_team(teams[i]+[m],roles,skills,weights)[0]))
        teams[idx].append(m)
    # Improve by trying cross-team swaps; keep locked placements fixed.
    for _ in range(min(350,len(members)*8)):
        if n<2: break
        a,b=rng.sample(range(n),2)
        if not teams[a] or not teams[b]: continue
        ia,ib=rng.randrange(len(teams[a])),rng.randrange(len(teams[b]))
        before=score_team(teams[a],roles,skills,weights)[0]+score_team(teams[b],roles,skills,weights)[0]
        teams[a][ia],teams[b][ib]=teams[b][ib],teams[a][ia]
        after=score_team(teams[a],roles,skills,weights)[0]+score_team(teams[b],roles,skills,weights)[0]
        if after<before: teams[a][ia],teams[b][ib]=teams[b][ib],teams[a][ia]
    result=[]
    for i,team in enumerate(teams):
        score,parts=score_team(team,roles,skills,weights)
        placed=[]
        for m in team:
            best_skill=max(m["skills"],key=m["skills"].get) if m["skills"] else "teamwork"
            reason=f"Role: {m['role']}. Strength: {best_skill}. Shared availability: {len(set(m['availability']) & set.intersection(*(set(x['availability']) for x in team)))} common slots." if len(team)>1 else f"Role: {m['role']}. Strength: {best_skill}."
            placed.append({**m,"reason":reason,"assigned_role":m["role"]})
        result.append({"name":f"Team {i+1}","score":score,"breakdown":parts,"members":placed,
                       "shared_hours":len(set.intersection(*(set(x["availability"]) for x in team))) if team else 0})
    return result
