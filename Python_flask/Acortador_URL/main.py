import secrets

from flask import Flask, render_template, request, abort, redirect, random

from config import APP_BASE_URL, SECRET_KEY, DB_HOST, DB_PORT, DB_USER, DB_PASSWORD, DB_NAME
from models import Redirecciones, Perfiles, Visitas

app = Flask(__name__)

# Static files
app.static_folder = 'static'
app.static_url_path = '/static'

@app.get('/')
def index():
    return render_template('crear_url.html', app_base_url=APP_BASE_URL)

@app.post('/')
def create_shortlink():
    # Obtener la URL enviada desde el formulario HTML
    url_origen = request.form.get('url')

    # Generar un código aleatorio
    codigo = secrets.token_urlsafe(8)
    url_corta = f"bifrost/{codigo}"

    # Guardar la URL en la base de datos
    Redirecciones.insertar_url(url_origen, url_corta)
    # Renderizar la plantilla con los datos
    return render_template(
        'crear_url.html',
        app_base_url=APP_BASE_URL,
        url_origen=url_origen,
        url_corta=url_corta
    )

@app.get('/bifrost/<codigo>')
def redirect_to_url(codigo):
    id_perfil = request.cookies.get('id_perfil')
    perfil = Perfiles.get(id_perfil)
    if not perfil:
        id_perfil = random.randint(10000000, 99999999)
        nuevo_perfil = Perfiles(id_perfil=id_perfil)
        nuevo_perfil.save()
    redir = Redirecciones.recuperar_url(f"bifrost/{codigo}")

    if redir:
        Visitas.insertar_visita(id_perfil=id_perfil, url_corta=f"bifrost/{codigo}", fecha_visita=datetime.now())


    #############################################
    url_corta = f"bifrost/{codigo}"

    url_origen = Redirecciones.recuperar_url(url_corta)

    if url_origen is None:
        abort(404)
    ###############################################
    return redirect(url_origen)

@app.errorhandler(404)
def page_not_found(e):
    return render_template('404.html'), 404