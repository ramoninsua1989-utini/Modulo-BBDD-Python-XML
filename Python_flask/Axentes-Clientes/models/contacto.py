from sqlalchemy import *
from base import Base


class Contacto(Base):
    __tablename__ = "contacto"

    id_contacto = Column(Integer, primary_key=True)
    nome = Column(String(100), nullable=False)
    enderezo = Column(String(200))
    telefono = Column(String(20), nullable=False)
    email = Column(String(50), nullable=False)
    notas = Column(String(500))
    
    def __str__(self):
        return f"{self.nome} (Contacto ID: {self.id_contacto})"