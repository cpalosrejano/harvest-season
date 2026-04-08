import 'package:harvest/domain/models/produce_type.dart';

class Produce {
  final String id;
  final String name;
  final ProduceType type;
  final List<int> harvestMonths;
  final String imageUrl;

  Produce(this.id, this.name, this.type, this.harvestMonths, this.imageUrl);
}