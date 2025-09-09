import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final CollectionReference contents = FirebaseFirestore.instance.collection(
    'contents',
  );

  Stream<QuerySnapshot> getContents() => contents.snapshots();
}
