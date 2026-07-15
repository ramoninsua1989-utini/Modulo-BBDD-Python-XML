from sqlalchemy import Column, Date, ForeignKey, Integer
from sqlalchemy.orm import relationship
from base import Base


class Cliente(Base):
    __tablename__ = "cliente"

    id_cliente = Column(Integer, ForeignKey("contacto.id_contacto"), primary_key=True)
    fech_conversion = Column(Date, nullable=False)

    contacto = relationship("Contacto")