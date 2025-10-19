from sqlalchemy import Column, String, Date, DateTime, func
from sqlalchemy.dialects.mysql import CHAR
from db import Base
import uuid

def _uuid_str():
    return str(uuid.uuid4())

class PatientORM(Base):
    __tablename__ = "patients"

    # UUID를 문자열(36)로 저장. (MySQL BINARY(16)로 바꿔도 됨)
    id = Column(CHAR(36), primary_key=True, default=_uuid_str)

    first_name = Column(String(100), nullable=False)
    last_name  = Column(String(100), nullable=False)
    date_of_birth = Column(Date, nullable=True)

    # 자유 텍스트 성별 (pydantic과 일치)  :contentReference[oaicite:3]{index=3}
    gender = Column(String(32), nullable=True)

    phone_number     = Column(String(40), nullable=True)
    email            = Column(String(255), nullable=True, unique=False)
    address          = Column(String(255), nullable=True)
    emergency_contact= Column(String(255), nullable=True)

    created_at = Column(DateTime(timezone=True), server_default=func.now(), nullable=False)
    updated_at = Column(DateTime(timezone=True), server_default=func.now(), onupdate=func.now())