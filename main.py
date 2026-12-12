import csv, io, json, os
from fastapi import FastAPI, Depends, HTTPException, UploadFile, File
from fastapi.middleware.cors import CORSMiddleware
from fastapi.responses import StreamingResponse
from sqlalchemy.orm import Session
from sqlalchemy import select
from data_layer.database import Base, engine, get_db, SessionLocal
from data_layer.models import User, Course, Enrollment, Profile, Team, TeamMember, AuditLog
from .schemas import LoginIn, ProfileIn, CourseIn, SwapIn, LockIn
from .security import hash_password, verify_password, create_token, current_user, allow
from .matcher import generate

app=FastAPI(title="TeamMatch API",version="1.0.0",description="Transparent, balanced student team formation")
origins=os.getenv("CORS_ORIGINS","http://localhost:5173").split(",")
app.add_middleware(CORSMiddleware,allow_origins=origins,allow_credentials=True,allow_methods=["*"],allow_headers=["*"])

def audit(db,user,action,target,details="{}"):
    db.add(AuditLog(actor_id=user.id,action=action,target=str(target),details=details))
def seed():
    Base.metadata.create_all(bind=engine)
    db=SessionLocal()
    try:
        if db.scalar(select(User).where(User.email=="instructor@teammatch.demo")): return
        instructor=User(name="Dr. Sarah Morgan",email="instructor@teammatch.demo",password_hash=hash_password("TeamMatch123!"),role="instructor")
        admin=User(name="System Admin",email="admin@teammatch.demo",password_hash=hash_password("TeamMatch123!"),role="admin")
        db.add_all([instructor,admin]); db.flush()
        course=Course(name="Software Engineering Studio",code="SE-2026",instructor_id=instructor.id,team_size=5)
        db.add(course); db.flush()
        roles=["Frontend","Backend","Data","Design","QA","Product","Backend","Frontend","Data","QA"]
        skills=["Python","JavaScript","SQL","Figma","Testing","Communication","React","Analytics"]
        first=None
        names=["Alex Morgan","Maya Chen","Noah Williams","Olivia Patel","Ethan Brooks","Isabella Garcia","Liam Johnson","Amara Okafor","Lucas Martin","Sofia Ahmed","Daniel Kim","Layla Hassan","Omar Farouk","Zoe Taylor","Adam Wilson","Nour Khaled","Mia Davis","Youssef Ali","Hana Saleh","Ryan Clark"]
        for i,name in enumerate(names):
            email="student@teammatch.demo" if i==0 else f"student{i+1}@teammatch.demo"
            u=User(name=name,email=email,password_hash=hash_password("TeamMatch123!"),role="student")
            db.add(u); db.flush()
            sk={s: (4 if (i+j)%4==0 else 3 if (i+j)%3==0 else 2) for j,s in enumerate(skills) if (i+j)%3!=1}
            av=[f"{day}-{hour}" for day in ["Mon","Tue","Wed","Thu","Sun"] for hour in [10,12,14] if (i+hour+len(day))%3!=0]
            interests=[x for j,x in enumerate(["AI","Web","Research","Design","Data","Robotics"]) if (i+j)%3!=0]
            db.add(Profile(user_id=u.id,preferred_role=roles[i%len(roles)],experience=i%5+1,skills=json.dumps(sk),availability=json.dumps(av),interests=json.dumps(interests)))
            db.add(Enrollment(course_id=course.id,student_id=u.id))
        db.commit()
    finally: db.close()

@app.on_event("startup")
def startup(): seed()

@app.get("/health")
def health(): return {"status":"ok","service":"teammatch-api"}

@app.post("/api/v1/auth/login")
def login(payload:LoginIn,db:Session=Depends(get_db)):
    user=db.scalar(select(User).where(User.email==payload.email.lower()))
    if not user or not verify_password(payload.password,user.password_hash): raise HTTPException(401,"Incorrect email or password")
    return {"access_token":create_token(user),"token_type":"bearer","user":{"id":user.id,"name":user.name,"email":user.email,"role":user.role,"language":user.language}}

@app.get("/api/v1/me")
def me(user:User=Depends(current_user)):
    return {"id":user.id,"name":user.name,"email":user.email,"role":user.role,"language":user.language}

@app.get("/api/v1/courses")
def courses(db:Session=Depends(get_db),user:User=Depends(current_user)):
    if user.role=="instructor": rows=db.scalars(select(Course).where(Course.instructor_id==user.id)).all()
    elif user.role=="admin": rows=db.scalars(select(Course)).all()
    else:
        ids=select(Enrollment.course_id).where(Enrollment.student_id==user.id)
        rows=db.scalars(select(Course).where(Course.id.in_(ids))).all()
    return [course_out(c,db) for c in rows]

def course_out(c,db):
    count=db.scalar(select(Enrollment).where(Enrollment.course_id==c.id).count()) if False else len(db.scalars(select(Enrollment).where(Enrollment.course_id==c.id)).all())
    return {"id":c.id,"name":c.name,"code":c.code,"team_size":c.team_size,"required_roles":json.loads(c.required_roles),"required_skills":json.loads(c.required_skills),"weights":json.loads(c.weights),"published":c.published,"student_count":count}

@app.post("/api/v1/courses")
def create_course(payload:CourseIn,db:Session=Depends(get_db),user:User=Depends(allow("instructor","admin"))):
    if abs(sum(payload.weights.values())-1)>0.001: raise HTTPException(422,"Weights must sum to 1.0")
    if db.scalar(select(Course).where(Course.code==payload.code)): raise HTTPException(409,"Course code already exists")
    c=Course(name=payload.name,code=payload.code,instructor_id=user.id,team_size=payload.team_size,required_roles=json.dumps(payload.required_roles),required_skills=json.dumps(payload.required_skills),weights=json.dumps(payload.weights))
    db.add(c); db.commit(); db.refresh(c); audit(db,user,"course_created",c.id); db.commit()
    return course_out(c,db)

@app.get("/api/v1/courses/{cid}/students")
def students(cid:int,db:Session=Depends(get_db),user:User=Depends(current_user)):
    c=db.get(Course,cid)
    if not c: raise HTTPException(404,"Course not found")
    if user.role=="instructor" and c.instructor_id!=user.id: raise HTTPException(403,"Forbidden")
    ids=db.scalars(select(Enrollment.student_id).where(Enrollment.course_id==cid)).all()
    users=db.scalars(select(User).where(User.id.in_(ids))).all()
    return [user_out(u) for u in users]

def user_out(u):
    p=u.profile
    return {"id":u.id,"name":u.name,"email":u.email,"role":u.role,"preferred_role":p.preferred_role if p else "Generalist","experience":p.experience if p else 1,"skills":json.loads(p.skills) if p else {},"availability":json.loads(p.availability) if p else [],"interests":json.loads(p.interests) if p else []}

@app.get("/api/v1/courses/{cid}/profile")
def get_profile(cid:int,db:Session=Depends(get_db),user:User=Depends(allow("student"))):
    if not db.scalar(select(Enrollment).where(Enrollment.course_id==cid,Enrollment.student_id==user.id)): raise HTTPException(404,"Enrollment not found")
    return user_out(user)

@app.put("/api/v1/courses/{cid}/profile")
def update_profile(cid:int,payload:ProfileIn,db:Session=Depends(get_db),user:User=Depends(allow("student"))):
    if not db.scalar(select(Enrollment).where(Enrollment.course_id==cid,Enrollment.student_id==user.id)): raise HTTPException(404,"Enrollment not found")
    p=user.profile
    if not p: p=Profile(user_id=user.id); db.add(p)
    p.preferred_role=payload.preferred_role; p.experience=payload.experience;p.skills=json.dumps(payload.skills);p.availability=json.dumps(payload.availability);p.interests=json.dumps(payload.interests)
    db.commit();db.refresh(user);return user_out(user)

@app.post("/api/v1/courses/{cid}/students/import")
async def import_students(cid:int,file:UploadFile=File(...),db:Session=Depends(get_db),user:User=Depends(allow("instructor","admin"))):
    c=db.get(Course,cid)
    if not c or (user.role=="instructor" and c.instructor_id!=user.id): raise HTTPException(404,"Course not found")
    if not file.filename.lower().endswith(".csv"): raise HTTPException(400,"Upload a CSV file")
    content=(await file.read()).decode("utf-8-sig")
    reader=csv.DictReader(io.StringIO(content)); added=0; errors=[]
    for line,row in enumerate(reader,start=2):
        email=(row.get("email") or "").strip().lower(); name=(row.get("name") or "").strip()
        if not email or not name: errors.append({"line":line,"error":"name and email are required"});continue
        u=db.scalar(select(User).where(User.email==email))
        if not u:
            u=User(name=name,email=email,password_hash=hash_password("ChangeMe123!"),role="student")
            db.add(u);db.flush();db.add(Profile(user_id=u.id))
        if not db.scalar(select(Enrollment).where(Enrollment.course_id==cid,Enrollment.student_id==u.id)):
            db.add(Enrollment(course_id=cid,student_id=u.id));added+=1
    db.commit()
    return {"added":added,"errors":errors,"note":"Imported students receive temporary password ChangeMe123!; ask them to change it."}

@app.put("/api/v1/courses/{cid}/settings")
def settings(cid:int,payload:CourseIn,db:Session=Depends(get_db),user:User=Depends(allow("instructor","admin"))):
    c=db.get(Course,cid)
    if not c or (user.role=="instructor" and c.instructor_id!=user.id): raise HTTPException(404,"Course not found")
    if abs(sum(payload.weights.values())-1)>0.001: raise HTTPException(422,"Weights must sum to 1.0")
    c.name=payload.name;c.team_size=payload.team_size;c.required_roles=json.dumps(payload.required_roles);c.required_skills=json.dumps(payload.required_skills);c.weights=json.dumps(payload.weights)
    audit(db,user,"settings_updated",cid);db.commit();return course_out(c,db)

@app.post("/api/v1/courses/{cid}/matching/runs")
def run_matching(cid:int,seed:int=42,db:Session=Depends(get_db),user:User=Depends(allow("instructor","admin"))):
    c=db.get(Course,cid)
    if not c or (user.role=="instructor" and c.instructor_id!=user.id): raise HTTPException(404,"Course not found")
    ids=db.scalars(select(Enrollment.student_id).where(Enrollment.course_id==cid)).all()
    people=db.scalars(select(User).where(User.id.in_(ids))).all()
    if len(people)<2: raise HTTPException(422,"Add at least two students before generating teams")
    results=generate(people,c,seed)
    for t in db.scalars(select(Team).where(Team.course_id==cid)).all():
        for m in db.scalars(select(TeamMember).where(TeamMember.team_id==t.id)).all(): db.delete(m)
        db.delete(t)
    run_id=int(__import__("datetime").datetime.now().timestamp())
    for item in results:
        t=Team(course_id=cid,name=item["name"],score=item["score"],run_id=run_id);db.add(t);db.flush()
        for m in item["members"]:
            db.add(TeamMember(team_id=t.id,student_id=m["id"],assigned_role=m["assigned_role"],reason=m["reason"]))
    c.published=False;audit(db,user,"matching_generated",cid,json.dumps({"seed":seed,"students":len(people)}));db.commit()
    return {"run_id":run_id,"seed":seed,"teams":team_payload(db,cid),"status":"completed"}

def team_payload(db,cid):
    teams=db.scalars(select(Team).where(Team.course_id==cid).order_by(Team.id)).all();out=[]
    for t in teams:
        members=db.scalars(select(TeamMember).where(TeamMember.team_id==t.id)).all()
        people=[]
        for m in members:
            u=db.get(User,m.student_id);p=u.profile
            people.append({"id":u.id,"name":u.name,"email":u.email,"assigned_role":m.assigned_role,"locked":m.locked,"reason":m.reason,"preferred_role":p.preferred_role if p else "Generalist","experience":p.experience if p else 1})
        out.append({"id":t.id,"name":t.name,"score":t.score,"members":people})
    return out

@app.get("/api/v1/courses/{cid}/teams")
def get_teams(cid:int,db:Session=Depends(get_db),user:User=Depends(current_user)):
    c=db.get(Course,cid)
    if not c: raise HTTPException(404,"Course not found")
    if user.role=="student" and not c.published: raise HTTPException(403,"Teams have not been published yet")
    if user.role=="instructor" and c.instructor_id!=user.id: raise HTTPException(403,"Forbidden")
    return team_payload(db,cid)

@app.post("/api/v1/teams/{tid}/swap")
def swap(tid:int,payload:SwapIn,db:Session=Depends(get_db),user:User=Depends(allow("instructor","admin"))):
    t1=db.get(Team,tid);m1=db.scalar(select(TeamMember).where(TeamMember.team_id==tid,TeamMember.student_id==payload.student_a))
    m2=db.scalar(select(TeamMember).where(TeamMember.student_id==payload.student_b))
    if not t1 or not m1 or not m2: raise HTTPException(404,"Team member not found")
    t2=db.get(Team,m2.team_id)
    if t1.course_id!=t2.course_id: raise HTTPException(400,"Students must be in the same course")
    if m1.locked or m2.locked: raise HTTPException(409,"Unlock both members before swapping")
    m1.student_id,m2.student_id=m2.student_id,m1.student_id
    audit(db,user,"members_swapped",tid,json.dumps({"student_a":payload.student_a,"student_b":payload.student_b}))
    db.commit();return team_payload(db,t1.course_id)

@app.put("/api/v1/teams/{tid}/members/{sid}/lock")
def lock_member(tid:int,sid:int,payload:LockIn,db:Session=Depends(get_db),user:User=Depends(allow("instructor","admin"))):
    m=db.scalar(select(TeamMember).where(TeamMember.team_id==tid,TeamMember.student_id==sid))
    if not m: raise HTTPException(404,"Team member not found")
    m.locked=payload.locked;audit(db,user,"member_locked" if payload.locked else "member_unlocked",sid);db.commit()
    return {"locked":m.locked}

@app.post("/api/v1/courses/{cid}/publish")
def publish(cid:int,published:bool=True,db:Session=Depends(get_db),user:User=Depends(allow("instructor","admin"))):
    c=db.get(Course,cid)
    if not c or (user.role=="instructor" and c.instructor_id!=user.id): raise HTTPException(404,"Course not found")
    c.published=published;audit(db,user,"published" if published else "unpublished",cid);db.commit()
    return {"published":c.published}

@app.get("/api/v1/courses/{cid}/my-team")
def my_team(cid:int,db:Session=Depends(get_db),user:User=Depends(allow("student"))):
    c=db.get(Course,cid)
    if not c or not c.published: raise HTTPException(404,"Published team not found")
    m=db.scalar(select(TeamMember).where(TeamMember.student_id==user.id,TeamMember.team_id.in_(select(Team.id).where(Team.course_id==cid))))
    if not m: raise HTTPException(404,"You are not assigned to a team")
    t=db.get(Team,m.team_id);return {"team":team_payload(db,cid)[[x["id"] for x in team_payload(db,cid)].index(t.id)],"reason":m.reason}

@app.get("/api/v1/courses/{cid}/export")
def export(cid:int,db:Session=Depends(get_db),user:User=Depends(allow("instructor","admin"))):
    c=db.get(Course,cid)
    if not c or (user.role=="instructor" and c.instructor_id!=user.id): raise HTTPException(404,"Course not found")
    buf=io.StringIO();w=csv.writer(buf);w.writerow(["Team","Student","Email","Assigned role","Score","Locked","Placement explanation"])
    for t in team_payload(db,cid):
        for m in t["members"]: w.writerow([t["name"],m["name"],m["email"],m["assigned_role"],t["score"],m["locked"],m["reason"]])
    return StreamingResponse(iter([buf.getvalue()]),media_type="text/csv",headers={"Content-Disposition":f'attachment; filename="{c.code}-teams.csv"'})

@app.get("/api/v1/audit")
def audit_log(db:Session=Depends(get_db),user:User=Depends(allow("admin","instructor"))):
    rows=db.scalars(select(AuditLog).order_by(AuditLog.created_at.desc()).limit(100)).all()
    return [{"id":x.id,"actor_id":x.actor_id,"action":x.action,"target":x.target,"details":x.details,"created_at":x.created_at.isoformat()} for x in rows]
