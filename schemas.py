from pydantic import BaseModel, EmailStr, Field
from typing import Optional

class LoginIn(BaseModel):
    email: EmailStr
    password: str
class ProfileIn(BaseModel):
    preferred_role: str = "Generalist"
    experience: int = Field(ge=1, le=5)
    skills: dict[str,int]
    availability: list[str]
    interests: list[str]
class CourseIn(BaseModel):
    name: str
    code: str
    team_size: int = Field(default=5, ge=2, le=10)
    required_roles: list[str] = []
    required_skills: list[str] = []
    weights: dict[str,float] = {"roles":.3,"skills":.25,"overlap":.25,"interest":.1,"experience":.1}
class SwapIn(BaseModel):
    student_a: int
    student_b: int
class LockIn(BaseModel):
    locked: bool
