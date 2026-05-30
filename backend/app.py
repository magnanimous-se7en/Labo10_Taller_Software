# app.py - Backend TechStore S.A.C. con Arquitectura MVC
import os
from flask import Flask
from flask_cors import CORS

from config import Config
from models.db import init_db
from controllers.auth_controller import auth_bp
from controllers.product_controller import product_bp
from controllers.web_controller import web_bp


def create_app():
    """Crea y configura la aplicación Flask."""
    app = Flask(
        __name__,
        template_folder='views/templates',
        static_folder='static'
    )
    app.config.from_object(Config)

    # Habilitar CORS para permitir peticiones desde Flutter y web
    CORS(app, resources={r"/api/*": {"origins": "*"}})

    # Registrar controladores mediante Blueprints
    app.register_blueprint(auth_bp)
    app.register_blueprint(product_bp)
    app.register_blueprint(web_bp)

    return app


app = create_app()

# Inicializar base de datos al arrancar (necesario para Render)
with app.app_context():
    init_db()

if __name__ == '__main__':
    port = int(os.environ.get('PORT', 5000))
    debug = os.environ.get('FLASK_DEBUG', '0') == '1'
    app.run(debug=debug, host='0.0.0.0', port=port)