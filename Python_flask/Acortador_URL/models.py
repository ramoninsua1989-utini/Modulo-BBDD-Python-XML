# Importa la librería psycopg para conectarse y trabajar con PostgreSQL
import psycopg

# Importa dataclass para crear clases que almacenan datos automáticamente
from dataclasses import dataclass

# Importa datetime para manejar fechas y horas
from datetime import datetime

# Importa las variables de configuración de la conexión a la base de datos
from config import DB_HOST, DB_PORT, DB_USER, DB_PASSWORD, DB_NAME


# Función encargada de crear y devolver una conexión con la base de datos
def get_db_connection():
    # Realiza la conexión a PostgreSQL usando los datos de configuración
    return psycopg.connect(
        f"host={DB_HOST} port={DB_PORT} user={DB_USER} password={DB_PASSWORD} dbname={DB_NAME}"
    )

# Define la clase Perfiles como una estructura de datos mediante dataclass
@dataclass
class Perfiles:
    # Código único utilizado para identificar el perfil
    id_perfil: int
    
    # Fecha creación del perfil
    fecha_creacion: datetime
    
    # Ultimo acceso del perfil
    ultimo_acceso: datetime

    #Método para guardar perfil
    def save(self):
        conn = get_db_connection()
        cursor = conn.cursor()

        cursor.execute(
            "INSERT INTO perfiles (id_perfil, fecha_creacion, ultimo_acceso) VALUES (%s, %s, %s) ON CONFLICT UPDATE SET ultimo_acceso = %s",
            (self.id_perfil, self.fecha_creacion, self.ultimo_acceso),
        )

        conn.commit()
        cursor.close()
        conn.close()

@dataclass
class Redirecciones:
    # URL de origen
    url_origen: str

    # URL acortada
    url_corta: str

    # Inserta una nueva URL en la base de datos
    @staticmethod
    def insertar_url(url_origen, url_corta):
        conn = get_db_connection()
        cursor = conn.cursor()

        cursor.execute(
            "INSERT INTO redirecciones (url_origen, url_corta) VALUES (%s, %s)",
            (url_origen, url_corta),
        )

        conn.commit()
        cursor.close()
        conn.close()

    # Recuperar URL acortada
    @staticmethod
    def recuperar_url(url_corta):
        conn = get_db_connection()
        cursor = conn.cursor()

        cursor.execute(
            "SELECT url_origen FROM redirecciones WHERE url_corta = %s",
            (url_corta,)
        )

        resultado = cursor.fetchone()

        cursor.close()
        conn.close()

        if resultado:
            return resultado[0]

        return None

@dataclass
class Visitas:
    # Código único utilizado para identificar el perfil
    id_perfil: int

    # URL acortada
    url_corta: str

    # Identificador unico de la visita
    id_visita: int

    #Marca temporal de la visita
    fecha_visita: datetime

