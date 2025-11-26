abstract class DatabaseService {
  Future<void> addData({
    required String path,
    required Map<String, dynamic> data,
  });

  Future<Map<String, dynamic>?> getData({
    required String path,
    required String docId,
  });

  Future<bool> isDataExists({
    required String path,
    required String docId,
  });

  Stream<dynamic> streamData({
    required String path,
    Map<String, dynamic>? query,
  });

  Future<void> updateData({
    required String path,
    required Map<String, dynamic> data,
    String? documentId,
  });
}
