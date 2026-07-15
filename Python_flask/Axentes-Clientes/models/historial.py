from sqlalchemy import *
from base import Base



class Historial(Base):
    __tablename__ = "historial"

    id_historial = Column(Integer, primary_key=True)
    id_contacto = Column(Integer, nullable=False)
    marca_temporal = Column(Date, nullable=False)
    probabilidade_conversion = Column(SmallInteger, nullable=True)
    observacions = Column(String(500), nullable=True)
