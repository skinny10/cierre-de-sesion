import 'dart:async';
import 'package:flutter/material.dart';
import '../services/secure_storage_service.dart';

class InactivityProvider extends ChangeNotifier {
  final SecureStorageService _storageService = SecureStorageService();
  
  // Timer de inactividad (5 segundos para pruebas)
  static const int inactivityDuration = 5;
  
  Timer? _inactivityTimer;
  DateTime? _lastInteraction;
  bool _isAuthenticated = false;
  
  bool get isAuthenticated => _isAuthenticated;
  DateTime? get lastInteraction => _lastInteraction;
  
  InactivityProvider() {
    _checkSession();
  }
  
  // Verificar si hay sesión activa al iniciar
  Future<void> _checkSession() async {
    final hasSession = await _storageService.hasActiveSession();
    if (hasSession) {
      _isAuthenticated = true;
      resetTimer();
      notifyListeners();
    }
  }
  
  // Iniciar sesión
  Future<void> login(String username, String password) async {
    // Simulación de login (en producción aquí harías la validación real)
    if (username.isNotEmpty && password.isNotEmpty) {
      // Generar un token simulado
      final token = 'token_${username}_${DateTime.now().millisecondsSinceEpoch}';
      
      await _storageService.saveToken(token);
      _isAuthenticated = true;
      resetTimer();
      notifyListeners();
    }
  }
  
  // Resetear el timer de inactividad
  void resetTimer() {
    _lastInteraction = DateTime.now();
    _inactivityTimer?.cancel();
    
    _inactivityTimer = Timer(
      const Duration(seconds: inactivityDuration),
      () async {
        await _handleInactivity();
      },
    );
  }
  
  // Manejar inactividad
  Future<void> _handleInactivity() async {
    print('Usuario inactivo - Cerrando sesión...');
    
    // Guardar el tiempo de inactividad
    await _storageService.saveInactivityTime(DateTime.now());
    
    // Cerrar sesión
    await logout();
  }
  
  // Cerrar sesión
  Future<void> logout() async {
    _inactivityTimer?.cancel();
    _isAuthenticated = false;
    
    // Opcional: puedes comentar esta línea si quieres mantener el token
    // await _storageService.clearAll();
    
    notifyListeners();
  }
  
  // Obtener información de la última sesión
  Future<Map<String, String?>> getLastSessionInfo() async {
    final token = await _storageService.getToken();
    final inactivityTime = await _storageService.getInactivityTime();
    
    return {
      'token': token,
      'inactivityTime': inactivityTime?.toString(),
    };
  }
  
  @override
  void dispose() {
    _inactivityTimer?.cancel();
    super.dispose();
  }
}