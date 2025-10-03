import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCFAF8),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40),
            child: Column(
              children: [
                // Header
                Column(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: const BoxDecoration(
                        color: Color(0xFFE9A11C),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.book,
                        size: 48,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      "Hesap Oluşturun",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1B160E),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "XoAcademy'ye katılarak öğrenmeye başlayın.",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: Color(0xFF997E4D)),
                    ),
                  ],
                ),
                const SizedBox(height: 40),
                // Form (UI only)
                Column(
                  children: [
                    // Name Row
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: "Ad",
                              filled: true,
                              fillColor: const Color(0xFFF3EFE7),
                              prefixIcon: const Icon(
                                Icons.person,
                                color: Color(0xFF997E4D),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: "Soyad",
                              filled: true,
                              fillColor: const Color(0xFFF3EFE7),
                              prefixIcon: const Icon(
                                Icons.person,
                                color: Color(0xFF997E4D),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Email
                    TextField(
                      decoration: InputDecoration(
                        hintText: "E-posta",
                        filled: true,
                        fillColor: const Color(0xFFF3EFE7),
                        prefixIcon: const Icon(
                          Icons.mail,
                          color: Color(0xFF997E4D),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Password
                    TextField(
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: "Şifre",
                        filled: true,
                        fillColor: const Color(0xFFF3EFE7),
                        prefixIcon: const Icon(
                          Icons.lock,
                          color: Color(0xFF997E4D),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Confirm Password
                    TextField(
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: "Şifre Tekrar",
                        filled: true,
                        fillColor: const Color(0xFFF3EFE7),
                        prefixIcon: const Icon(
                          Icons.lock,
                          color: Color(0xFF997E4D),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Specialization Dropdown
                    DropdownButtonFormField<String>(
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xFFF3EFE7),
                        prefixIcon: const Icon(
                          Icons.code,
                          color: Color(0xFF997E4D),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      hint: const Text("İhtisas Seçin"),
                      items: const [
                        DropdownMenuItem(
                          value: "frontend",
                          child: Text("Frontend"),
                        ),
                        DropdownMenuItem(
                          value: "backend",
                          child: Text("Backend"),
                        ),
                        DropdownMenuItem(
                          value: "devops",
                          child: Text("DevOps"),
                        ),
                      ],
                      onChanged: (value) {},
                    ),
                    const SizedBox(height: 16),
                    // Experience Dropdown
                    DropdownButtonFormField<String>(
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xFFF3EFE7),
                        prefixIcon: const Icon(
                          Icons.access_time,
                          color: Color(0xFF997E4D),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      hint: const Text("Tecrübe Yılı Seçin"),
                      items: const [
                        DropdownMenuItem(value: "1", child: Text("1 Yıl")),
                        DropdownMenuItem(value: "2-5", child: Text("2-5 Yıl")),
                        DropdownMenuItem(value: "5+", child: Text("5+ Yıl")),
                      ],
                      onChanged: (value) {},
                    ),
                    const SizedBox(height: 24),
                    // Register Button
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFE9A11C),
                        foregroundColor: Colors.white,
                        minimumSize: const Size.fromHeight(50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text("Kayıt Ol"),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                // Footer
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Zaten bir hesabınız var mı?",
                      style: TextStyle(color: Color(0xFF997E4D), fontSize: 14),
                    ),
                    TextButton(
                      onPressed: () {
                        context.go('/login');
                      },
                      style: TextButton.styleFrom(
                        foregroundColor: const Color(0xFFE9A11C),
                        textStyle: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                      child: const Text("Giriş Yapın"),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
