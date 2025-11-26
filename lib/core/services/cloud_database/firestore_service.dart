import 'package:cloud_firestore/cloud_firestore.dart';

import 'database_service.dart';

class FirestoreService implements DatabaseService {
  final _db = FirebaseFirestore.instance;

  @override
  Future<void> addData({
    required String path,
    required Map<String, dynamic> data,
  }) async {
    await _db.collection(path).add(data);
  }

  @override
  Future<Map<String, dynamic>?> getData({
    required String path,
    required String docId,
  }) async {
    return null;
    // var snapshot = await _firestore.collection(path).doc(docId).get();
    // return snapshot.data();
  }

  @override
  Stream streamData({
    required String path,
    Map<String, dynamic>? query,
  }) async* {
    Query<Map<String, dynamic>> data = _db.collection(path);
    if (query != null) {
      if (query['orderBy'] != null) {
        var orderByField = query['orderBy'];
        var descending = query['descending'];
        data = data.orderBy(orderByField, descending: descending);
      }
      if (query['limit'] != null) {
        var limit = query['limit'];
        data = data.limit(limit);
      }
    }
    await for (var result in data.snapshots()) {
      yield result.docs.map((e) => e.data()).toList();
    }
  }

  @override
  Future<void> updateData({
    required String path,
    required Map<String, dynamic> data,
    String? documentId,
  }) async {
    await _db.collection(path).doc(documentId).update(data);
  }

  @override
  Future<bool> isDataExists({
    required String path,
    required String docId,
  }) async {
    var data = await _db.collection(path).doc(docId).get();
    return data.exists;
  }
}
