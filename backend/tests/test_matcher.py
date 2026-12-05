import json
from types import SimpleNamespace
from app.matcher import generate, score_team

def person(i, role, skills, availability):
    profile=SimpleNamespace(preferred_role=role,experience=(i%5)+1,skills=json.dumps(skills),availability=json.dumps(availability),interests='["AI","Web"]')
    return SimpleNamespace(id=i,name=f"Student {i}",profile=profile)

def test_team_score_is_bounded():
    people=[{"role":"Data","experience":2,"skills":{"Python":4},"availability":["Mon-10"],"interests":["AI"]}]
    score,parts=score_team(people,["Data"],["Python"],{"roles":.3,"skills":.25,"overlap":.25,"interest":.1,"experience":.1})
    assert 0 <= score <= 100
    assert parts["roles"] == 1

def test_generation_is_reproducible_and_places_everyone_once():
    people=[person(i,["Frontend","Backend","Data"][i%3],{"Python":3,"SQL":4},["Mon-10","Tue-10","Wed-10"]) for i in range(1,13)]
    course=SimpleNamespace(required_roles=json.dumps(["Frontend","Backend","Data"]),required_skills='["Python","SQL"]',weights='{"roles":0.3,"skills":0.25,"overlap":0.25,"interest":0.1,"experience":0.1}',team_size=4)
    a=generate(people,course,42);b=generate(people,course,42)
    ids=[m["id"] for team in a for m in team["members"]]
    assert len(ids)==12 and len(set(ids))==12
    assert [[m["id"] for m in t["members"]] for t in a]==[[m["id"] for m in t["members"]] for t in b]
