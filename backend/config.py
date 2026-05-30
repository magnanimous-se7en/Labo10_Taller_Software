# config.py - Configuración general del backend
import os
from dotenv import load_dotenv

# Cargar variables de entorno desde .env (si existe)
load_dotenv()

BASE_DIR = os.path.dirname(os.path.abspath(__file__))


class Config:
    """Configuración base de la aplicación Flask."""
    SECRET_KEY = os.environ.get('SECRET_KEY', 'techstore_secret_2026')
    DATABASE_PATH = os.environ.get('DATABASE_PATH', os.path.join(BASE_DIR, 'database.db'))