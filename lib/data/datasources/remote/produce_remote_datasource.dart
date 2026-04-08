import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:harvest/data/model/produce_dto.dart';

class ProduceRemoteDataSource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<int> getDataVersion() async {
    final doc = await _firestore.collection('config').doc('app_data').get();
    return doc.data()?['version'] ?? 0;
  }

Future<List<ProduceDTO>> fetchAllProduce() async {
  final snapshot = await _firestore.collection('produces').get();
  return snapshot.docs.map((doc) {
    return ProduceDTO.fromJson(doc.data(), doc.id);
  }).toList();
}
}