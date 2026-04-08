import 'package:harvest/domain/models/produce.dart';
import 'package:harvest/domain/models/produce_type.dart';

class ProduceDTO {
  final String id;
  final String name;
  final String type;
  final List<int> harvestMonths;
  final String imageUrl;

  ProduceDTO({
    required this.id,
    required this.name,
    required this.type,
    required this.harvestMonths,
    required this.imageUrl,
  });

  // De JSON (Map) a DTO
  factory ProduceDTO.fromJson(Map<String, dynamic> json, String documentId) {
    return ProduceDTO(
      id: documentId.isEmpty ? (json['id'] ?? '') : documentId,
      name: json['name'] ?? '',
      type: json['type'] ?? 'fruit',
      harvestMonths: List<int>.from(json['harvestMonths'] ?? []),
      imageUrl: json['imageUrl'] ?? '',
    );
  }

  // De DTO a JSON (Map) para guardar en local
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'harvestMonths': harvestMonths,
      'imageUrl': imageUrl,
    };
  }

  // De DTO a Modelo de Dominio
  Produce toDomain() {
    return Produce(
      id,
      name,
      type == 'fruit' ? ProduceType.fruit : ProduceType.vegetable,
      harvestMonths,
      imageUrl,
    );
  }
}