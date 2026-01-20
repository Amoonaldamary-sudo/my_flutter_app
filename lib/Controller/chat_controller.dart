import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class ChatController extends GetxController {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> addProject(String title) async {
    await _db.collection('projects').add({
      'title': title,
      'userId': _auth.currentUser?.uid,
      'createdAt': Timestamp.now(),
    });
  }

  // جلب المشاريع الخاصة بالمستخدم الحالي فقط
  Stream<QuerySnapshot> getProjects() {
    return _db.collection('projects')
        .where('userId', isEqualTo: _auth.currentUser?.uid)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  // حذف مشروع
  Future<void> deleteProject(String id) async {
    await _db.collection('projects').doc(id).delete();
  }

  // تعديل اسم مشروع
  Future<void> updateProject(String id, String newTitle) async {
    await _db.collection('projects').doc(id).update({'title': newTitle});
  }
}