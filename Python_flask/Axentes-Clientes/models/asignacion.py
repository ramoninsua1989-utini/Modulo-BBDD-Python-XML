from sqlalchemy import Column, ForeignKey, Integer
from sqlalchemy.orm import relationship
from base import Base


class Asignacion(Base):
    __tablename__ = "asignacion"

    id_axente = Column(Integer, ForeignKey("axente.id_axente"), nullable=False, primary_key=True)
    id_contacto = Column(Integer, ForeignKey("contacto.id_contacto"), nullable=False, primary_key=True)

    axente = relationship("Axente")
    contacto = relationship("Contacto")
