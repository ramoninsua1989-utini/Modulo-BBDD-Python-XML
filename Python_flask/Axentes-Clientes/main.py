# Importa las clases necesarias de SQLAdmin para crear paneles de administración
from sqladmin import Admin, ModelView

# Importa la aplicación base de Starlette (framework ASGI ligero)
from starlette.applications import Starlette

# Importa SQLAlchemy para crear la conexión con la base de datos
from sqlalchemy import create_engine
from starlette.responses import RedirectResponse

# Importa los modelos de la base de datos
from models.contacto import Contacto
from models.axente import Axente
from models.cliente import Cliente
from models.asignacion import Asignacion
from models.prospeccion import Prospeccion
from models.historial import Historial

# ----------------------------------------------------
# CONEXIÓN A LA BASE DE DATOS
# ----------------------------------------------------

# Crea el motor de conexión a PostgreSQL usando SQLAlchemy
# Formato: postgresql+psycopg://usuario:contraseña@host:puerto/base_de_datos
engine = create_engine("postgresql+psycopg://postgres:datw26@localhost:5432/CRM",

# Sirve para mostrar en consola todas las consultas SQL ejecutadas (debug)
echo = True)
# ----------------------------------------------------
# CREACIÓN DE LA APLICACIÓN
# ----------------------------------------------------

# Crea la aplicación ASGI principal con Starlette
app = Starlette()
async def root(request):
    return RedirectResponse(url="/admin", status_code=307)
app.add_route("/",root) # Redirige a la ruta del panel de administración

# Inicializa el panel de administración SQLAdmin asociado a la app y la base de datos
admin = Admin(app, engine)

# ----------------------------------------------------
# VISTAS DE ADMINISTRACIÓN
# ----------------------------------------------------

# Vista de administración para el modelo Contacto
class ContactoAdmin(ModelView, model=Contacto):
    # Define qué columnas se mostrarán en la lista del admin
    column_list = [
        Contacto.id_contacto,
        Contacto.nome,
        Contacto.enderezo,
        Contacto.telefono,
        Contacto.email,
        Contacto.notas
    ]

# Registra la vista en el panel de admin
admin.add_view(ContactoAdmin)

# ----------------------------------------------------

# Vista de administración para el modelo Axente
class AxenteAdmin(ModelView, model=Axente):
    # Columnas visibles en el listado de Axente
    column_list = [
        Axente.id_axente,
        Axente.nome,
        Axente.telefono,
        Axente.email
    ]

# Registra la vista en el panel de admin
admin.add_view(AxenteAdmin)

# ----------------------------------------------------

# Vista de administración para el modelo Cliente
class ClienteAdmin(ModelView, model=Cliente):
    # Columnas visibles en el listado de Cliente
    column_list = [
        Cliente.id_cliente,
        Cliente.contacto,
        Cliente.fech_conversion,
    ]

    column_labels = {
        Cliente.contacto: "Nombre contacto",
    }  

# Registra la vista en el panel de admin
admin.add_view(ClienteAdmin)
# ----------------------------------------------------

# Vista de administración para el modelo Asignacion
class AsignacionAdmin(ModelView, model=Asignacion):
    # Columnas visibles en el listado de Asignacion
    column_list = [
        Asignacion.id_contacto,
        Asignacion.contacto,
        Asignacion.id_axente,
        Asignacion.axente,
    ]
    column_labels = {
        Asignacion.contacto: "Nome contacto",
        Asignacion.axente: "Nome axente",
}

# Registra la vista en el panel de admin
admin.add_view(AsignacionAdmin)

# ----------------------------------------------------

# Vista de administración para el modelo Prospeccion
class ProspeccionAdmin(ModelView, model=Prospeccion):
    # Columnas visibles en el listado de Prospeccion
    column_list = [
        Prospeccion.id_prospeccion,
        Prospeccion.peche,
        Prospeccion.aceptado,
        Prospeccion.motivo
    ]

# Registra la vista en el panel de admin
admin.add_view(ProspeccionAdmin)

# ----------------------------------------------------

# Vista de administración para el modelo Historial
class HistorialAdmin(ModelView, model=Historial):
    # Columnas visibles en el listado de Historial
    column_list = [
        Historial.id_historial,
        Historial.id_contacto,
        Historial.marca_temporal,
        Historial.probabilidade_conversion,
        Historial.observacions
    ]

# Registra la vista en el panel de admin
admin.add_view(HistorialAdmin)
