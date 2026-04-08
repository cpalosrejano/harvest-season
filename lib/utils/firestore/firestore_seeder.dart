import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:harvest/domain/models/produce.dart';

class FirestoreSeeder {

  static Future<void> uploadDataset(List<Produce> dataset) async {
    final CollectionReference produces = 
        FirebaseFirestore.instance.collection('produces');

    print("FirestoreSeeder: Iniciando carga masiva...");

    for (var item in dataset) {
      try {
        await produces.doc(item.id).set({
          'name': item.name,
          'type': item.type.name, // Guarda 'fruit' o 'vegetable'
          'harvestMonths': item.harvestMonths,
          'imageUrl': item.imageUrl,
        });
        await Future.delayed(const Duration(milliseconds: 400)); // Pequeña pausa para evitar sobrecarga
      print("FirestoreSeeder: Subido: ${item.id} ${item.name}");
      } catch (e) {
        print("FirestoreSeeder: Error al subir ${item.id} ${item.name}: $e");
      }
    }

    print("FirestoreSeeder: ¡Carga completada con éxito!");
  }
}