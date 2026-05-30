// lib/core/constants.dart

class AppConstants {
  // Para emulador Android, usar 10.0.2.2 en lugar de localhost
  // Para dispositivo físico, usar la IP de la PC en la red local (ej: 192.168.1.x)
  // Para producción en Render, usar la URL pública: https://tu-app.onrender.com
  //static const String baseUrl = 'http://10.0.2.2:5000';
  static const String baseUrl = 'http://127.0.0.1:5000';
  // Endpoints
  static const String loginEndpoint = '$baseUrl/api/login';
  static const String productosEndpoint = '$baseUrl/api/productos';
  static const String buscarEndpoint = '$baseUrl/api/productos/buscar';
}
