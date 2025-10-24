import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  final _storage = const FlutterSecureStorage();
  
  // Claves para almacenar datos
  static const String _tokenKey = 'user_token';
  static const String _inactivityTimeKey = 'inactivity_time';
  
  // Guardar token
  Future<void> saveToken(String token) async {
    await _storage.write(key: _tokenKey, value: token);
  }
  
  // Obtener token
  Future<String?> getToken() async {
    return await _storage.read(key: _tokenKey);
  }
  
  // Guardar tiempo de inactividad
  Future<void> saveInactivityTime(DateTime time) async {
    await _storage.write(
      key: _inactivityTimeKey, 
      value: time.toIso8601String()
    );
  }
  
  // Obtener tiempo de inactividad
  Future<DateTime?> getInactivityTime() async {
    final timeString = await _storage.read(key: _inactivityTimeKey);
    if (timeString != null) {
      return DateTime.parse(timeString);
    }
    return null;
  }
  
  // Limpiar todo (cerrar sesión)
  Future<void> clearAll() async {
    await _storage.deleteAll();
  }
  
  // Verificar si hay sesión activa
  Future<bool> hasActiveSession() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }
}