from sqlalchemy import *
from base import Base



class Prospeccion(Base):
    __tablename__ = "prospeccion"

    id_prospeccion = Column(Integer, primary_key=True)
    captacion = Column(Date, nullable=False)
    peche = Column(Date, nullable=True)
    aceptado = Column(Date, nullable=True)
    motivo = Column(String(500), nullable=True)
