import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../Controller/auth_controller.dart';
import '../Controller/chat_controller.dart';
import '../controllers/auth_controller.dart';
import 'new_chat_page.dart';

class HomeScreen extends StatelessWidget {
  final ChatController chatController = Get.put(ChatController());
  final AuthController authController = Get.find<AuthController>();

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF212121), // لون خلفية ChatGPT الأصلية
      appBar: AppBar(
        backgroundColor: const Color(0xFF212121),
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.white70),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        actions: [
          // أيقونة التعديل للانتقال لصفحة محادثة جديدة
          IconButton(
            icon: const Icon(Icons.edit_note, color: Colors.white70),
            onPressed: () => Get.to(() => const NewChatPage()),
          ),
        ],
      ),
      drawer: Drawer(
        width: MediaQuery.of(context).size.width * 0.8,
        backgroundColor: const Color(0xFF171717), // لون القائمة الداكن
        child: SafeArea(
          child: Column(
            children: [
              // شريط البحث
              _buildSearchBar(),

              // خيارات التنقل العلوية
              _buildMainOption(Icons.edit_square, "New chat", onTap: () => Get.to(() => const NewChatPage())),
              _buildMainOption(Icons.image_outlined, "Images"),
              _buildMainOption(Icons.grid_view_rounded, "Apps"),
              _buildMainOption(Icons.create_new_folder_outlined, "New project",
                  onTap: () => _showProjectDialog(context)),

              const SizedBox(height: 15),

              // عرض المشاريع من Firebase
              Expanded(
                child: StreamBuilder<QuerySnapshot>(
                  stream: chatController.getProjects(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) return const Center(child: CircularProgressIndicator(color: Colors.white12));
                    var docs = snapshot.data!.docs;
                    return ListView.builder(
                      itemCount: docs.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                          title: Text(docs[index]['title'],
                              style: const TextStyle(color: Colors.white, fontSize: 14)),
                          onTap: () {},
                        );
                      },
                    );
                  },
                ),
              ),

              const Divider(color: Colors.white12, height: 1),

              // زر تسجيل الخروج فقط
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.redAccent, size: 20),
                title: const Text("تسجيل الخروج", style: TextStyle(color: Colors.redAccent, fontSize: 14)),
                onTap: () => authController.logout(),
              ),
            ],
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // أيقونة ChatGPT في المنتصف
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white12),
              ),
              child: const Icon(Icons.bolt, color: Colors.white, size: 40),
            ),
            const SizedBox(height: 20),
            const Text("كيف يمكنني مساعدتك اليوم؟",
                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(15),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(color: const Color(0xFF2F2F2F), borderRadius: BorderRadius.circular(25)),
        child: const TextField(
          style: TextStyle(color: Colors.white),
          decoration: InputDecoration(
            icon: Icon(Icons.search, color: Colors.white54, size: 18),
            hintText: "Search",
            hintStyle: TextStyle(color: Colors.white54, fontSize: 14),
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }

  Widget _buildMainOption(IconData icon, String title, {VoidCallback? onTap}) {
    return ListTile(
      visualDensity: const VisualDensity(vertical: -2),
      leading: Icon(icon, color: Colors.white, size: 20),
      title: Text(title, style: const TextStyle(color: Colors.white, fontSize: 14)),
      onTap: onTap,
    );
  }

  void _showProjectDialog(BuildContext context) {
    TextEditingController controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF2F2F2F),
        title: const Text("مشروع جديد", style: TextStyle(color: Colors.white)),
        content: TextField(
          controller: controller,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(hintText: "اسم المشروع", hintStyle: TextStyle(color: Colors.white38)),
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text("إلغاء")),
          ElevatedButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                chatController.addProject(controller.text);
                Get.back();
              }
            },
            child: const Text("حفظ"),
          ),
        ],
      ),
    );
  }
}