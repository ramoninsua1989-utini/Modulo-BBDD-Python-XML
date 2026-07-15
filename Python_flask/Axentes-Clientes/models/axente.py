from sqlalchemy import *
from base import Base


class Axente(Base):
    __tablename__ = "axente"

    id_axente = Column(Integer, primary_key=True)
    nome = Column(String(100), nullable=False)
    telefono = Column(String(20), nullable=False)
    email = Column(String(50), nullable=False, unique=True)
    
    def __str__(self):
        return f"{self.nome} (Axente ID: {self.id_axente})"