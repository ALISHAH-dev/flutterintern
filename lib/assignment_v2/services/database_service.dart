import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/app_user.dart';

class DatabaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;


  final CollectionReference _usersCollection = 
      FirebaseFirestore.instance.collection('users');


  Future<void> updateUserData(String uid, String name, String email) async {
    return await _usersCollection.doc(uid).set({
      'name': name,
      'email': email,
      'uid': uid,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }


  Stream<AppUser> userData(String uid) {
    return _usersCollection.doc(uid).snapshots().map((doc) {
      if (doc.exists && doc.data() != null) {
        return AppUser.fromMap(doc.data() as Map<String, dynamic>);
      }
      return AppUser(uid: uid, email: '', name: 'Unknown');
    });
  }
}
