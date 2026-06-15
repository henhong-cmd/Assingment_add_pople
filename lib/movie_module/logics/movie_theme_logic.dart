import 'package:flutter/foundation.dart'; // Needed for kIsWeb flag
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class MovieThemeLogic extends ChangeNotifier {
  bool _dark = false;
  bool get dark => _dark;

  final _key = "MovieThemeLogic";
  final _storage = const FlutterSecureStorage();

  ThemeMode get themeMode => _dark ? ThemeMode.dark : ThemeMode.light;

  // Constructor runs as soon as provider is instantiated to load preference data
  MovieThemeLogic() {
    readTheme();
  }

  Future<void> readTheme() async {
    try {
      // FlutterSecureStorage requires web fallback handling on localhost builds
      if (kIsWeb) return; 
      
      String darkString = await _storage.read(key: _key) ?? "false";
      _dark = bool.tryParse(darkString) ?? false;
      notifyListeners();
    } catch (e) {
      debugPrint("Storage read error: $e");
    }
  }

  void toggleDark() {
    _dark = !_dark;
    notifyListeners();
    
    if (!kIsWeb) {
      _storage.write(key: _key, value: _dark.toString());
    }
  }
}
