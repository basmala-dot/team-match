from sqlalchemy import String, Integer, Float, Boolean, ForeignKey, Text, DateTime
from sqlalchemy.orm import Mapped, mapped_column, relationship
from datetime import datetime, timezone
from .database import Base

def now(): return datetime.now(timezone.utc)

class User(Base):
    __tablename__ = "users"
    id: Mapped[int] = mapped_column(primary_key=True)
    name: Mapped[str] = mapped_column(String(120))
    email: Mapped[str] = mapped_column(String(255), unique=True, index=True)
    password_hash: Mapped[str] = mapped_column(String(255))
    role: Mapped[str] = mapped_column(String(20), default="student")
    language: Mapped[str] = mapped_column(String(5), default="en")
    profile: Mapped["Profile"] = relationship(back_populates="user", uselist=False, cascade="all, delete-orphan")

class Course(Base):
    __tablename__ = "courses"
    id: Mapped[int] = mapped_column(primary_key=True)
    name: Mapped[str] = mapped_column(String(160))
    code: Mapped[str] = mapped_column(String(40), unique=True)
    instructor_id: Mapped[int] = mapped_column(ForeignKey("users.id"))
    team_size: Mapped[int] = mapped_column(Integer, default=5)
    required_roles: Mapped[str] = mapped_column(Text, default='["Frontend","Backend","Data","Design","QA"]')
    required_skills: Mapped[str] = mapped_column(Text, default='["Python","JavaScript","SQL","Communication"]')
    weights: Mapped[str] = mapped_column(Text, default='{"roles":0.3,"skills":0.25,"overlap":0.25,"interest":0.1,"experience":0.1}')
    published: Mapped[bool] = mapped_column(Boolean, default=False)
    created_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=now)

class Enrollment(Base):
    __tablename__ = "enrollments"
    id: Mapped[int] = mapped_column(primary_key=True)
    course_id: Mapped[int] = mapped_column(ForeignKey("courses.id"))
    student_id: Mapped[int] = mapped_column(ForeignKey("users.id"))
    __table_args__ = ()

class Profile(Base):
    __tablename__ = "profiles"
    id: Mapped[int] = mapped_column(primary_key=True)
    user_id: Mapped[int] = mapped_column(ForeignKey("users.id"), unique=True)
    preferred_role: Mapped[str] = mapped_column(String(80), default="Generalist")
    experience: Mapped[int] = mapped_column(Integer, default=2)
    skills: Mapped[str] = mapped_column(Text, default='{"Python":3,"JavaScript":2}')
    availability: Mapped[str] = mapped_column(Text, default='["Mon-10","Mon-11","Tue-10","Wed-14","Thu-11"]')
    interests: Mapped[str] = mapped_column(Text, default='["AI","Web","Research"]')
    user: Mapped[User] = relationship(back_populates="profile")

class Team(Base):
    __tablename__ = "teams"
    id: Mapped[int] = mapped_column(primary_key=True)
    course_id: Mapped[int] = mapped_column(ForeignKey("courses.id"))
    name: Mapped[str] = mapped_column(String(80))
    score: Mapped[float] = mapped_column(Float, default=0)
    run_id: Mapped[int] = mapped_column(Integer, default=1)

class TeamMember(Base):
    __tablename__ = "team_members"
    id: Mapped[int] = mapped_column(primary_key=True)
    team_id: Mapped[int] = mapped_column(ForeignKey("teams.id"))
    student_id: Mapped[int] = mapped_column(ForeignKey("users.id"))
    assigned_role: Mapped[str] = mapped_column(String(80), default="Contributor")
    locked: Mapped[bool] = mapped_column(Boolean, default=False)
    reason: Mapped[str] = mapped_column(Text, default="")

class AuditLog(Base):
    __tablename__ = "audit_log"
    id: Mapped[int] = mapped_column(primary_key=True)
    actor_id: Mapped[int] = mapped_column(Integer)
    action: Mapped[str] = mapped_column(String(80))
    target: Mapped[str] = mapped_column(String(120))
    details: Mapped[str] = mapped_column(Text, default="{}")
    created_at: Mapped[datetime] = mapped_column(DateTime(timezone=True), default=now)
