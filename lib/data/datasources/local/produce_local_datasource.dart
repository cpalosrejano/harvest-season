import 'dart:convert';
import 'package:harvest/data/model/produce_dto.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProduceLocalDataSource {
  static const String _storageKey = 'cached_produce_data';
  static const String _versionKey = 'local_data_version';

  Future<void> saveProduceData(List<ProduceDTO> dtos, int version) async {
    final prefs = await SharedPreferences.getInstance();
    
    // Convertimos la lista de DTOs a una lista de Mapas, y luego a String JSON
    final List<Map<String, dynamic>> jsonData = dtos.map((dto) => dto.toJson()).toList();
    final String jsonString = jsonEncode(jsonData);

    await prefs.setString(_storageKey, jsonString);
    await prefs.setInt(_versionKey, version);
    
    print("Caché local actualizada: Versión $version, ${dtos.length} productos.");
  }

  Future<List<ProduceDTO>?> getCachedProduce() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_storageKey);
    if (jsonString == null) return null;

    final List<dynamic> decodedData = jsonDecode(jsonString);
    return decodedData.map((item) => ProduceDTO.fromJson(item, "")).toList();
  }

  Future<int> getLocalVersion() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_versionKey) ?? 0;
  }
}