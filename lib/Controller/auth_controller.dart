import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  FirebaseAuth _auth = FirebaseAuth.instance;
  var isLoading = false.obs;

  // تسجيل دخول
  void login(String email, String password) async {
    try {
      isLoading.value = true;
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      Get.offAllNamed('/home');
    } catch (e) {
      Get.snackbar("خطأ", "فشل تسجيل الدخول: ${e.toString()}");
    } finally {
      isLoading.value = false;
    }
  }

  // إنشاء حساب جديد
  void register(String email, String password) async {
    try {
      isLoading.value = true;
      await _auth.createUserWithEmailAndPassword(email: email, password: password);
      Get.offAllNamed('/home');
    } catch (e) {
      Get.snackbar("خطأ", "فشل إنشاء الحساب");
    } finally {
      isLoading.value = false;
    }
  }

  // تسجيل خروج
  void logout() async {
    await _auth.signOut();
    Get.offAllNamed('/login');
  }
}