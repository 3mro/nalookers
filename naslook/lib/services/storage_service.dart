import 'package:firebase_storage/firebase_storage.dart';

class StorageService {
  StorageService({FirebaseStorage? storage}) : _storage = storage ?? FirebaseStorage.instance;

  final FirebaseStorage _storage;

  FirebaseStorage get storage => _storage;

  // TODO(naslook:storage): Implement upload and getDownloadUrl helpers
}

