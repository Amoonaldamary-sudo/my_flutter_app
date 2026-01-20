import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Controller/auth_controller.dart';
import '../controllers/auth_controller.dart';

class LoginScreen extends StatelessWidget {
  final AuthController authController = Get.put(AuthController());
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF343541),
      body: Padding(
        padding: EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.auto_awesome, size: 80, color: Colors.white),
            SizedBox(height: 20),
            Text("مرحباً بك في ChatGPT", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 40),
            TextField(
              controller: emailController,
              decoration: InputDecoration(hintText: "البريد الإلكتروني", fillColor: Color(0xFF444654), filled: true),
            ),
            SizedBox(height: 15),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(hintText: "كلمة المرور", fillColor: Color(0xFF444654), filled: true),
            ),
            SizedBox(height: 30),
            Obx(() => authController.isLoading.value
                ? CircularProgressIndicator()
                : ElevatedButton(
              onPressed: () => authController.login(emailController.text, passwordController.text),
              style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF10A37F), minimumSize: Size(double.infinity, 50)),
              child: Text("تسجيل الدخول"),
            )),
            TextButton(
              onPressed: () => authController.register(emailController.text, passwordController.text),
              child: Text("ليس لديك حساب؟ إنشاء حساب جديد", style: TextStyle(color: Colors.white70)),
            )
          ],
        ),
      ),
    );
  }
}