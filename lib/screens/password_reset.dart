import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PasswordResetPage extends StatefulWidget {
  const PasswordResetPage({super.key});

  @override
  State<PasswordResetPage> createState() => _PasswordResetPageState();
}

class _PasswordResetPageState extends State<PasswordResetPage> {
  bool _isPasswordVisible1 = false;
  bool _isPasswordVisible2 = false;

  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFFE9A11C);
    const backgroundColor = Color(0xFFFCFAF8);
    const textPrimary = Color(0xFF1B160E);
    const textSecondary = Color(0xFF997E4D);
    const inputBackground = Color(0xFFF3EFE7);

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Geri",
          style: GoogleFonts.lexend(
            color: textPrimary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

            // Lock icon
            Container(
              width: 80,
              height: 80,
              decoration: const BoxDecoration(
                color: primaryColor,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.lock_reset,
                color: Colors.white,
                size: 42,
              ),
            ),
            const SizedBox(height: 24),

            // Title
            Text(
              "Yeni Şifre Belirle",
              style: GoogleFonts.lexend(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: textPrimary,
              ),
            ),
            const SizedBox(height: 8),

            // Subtitle
            Text(
              "Lütfen yeni şifrenizi oluşturun. Şifreniz en az 8 karakter olmalıdır.",
              textAlign: TextAlign.center,
              style: GoogleFonts.notoSans(color: textSecondary, fontSize: 14),
            ),
            const SizedBox(height: 40),

            // --- New Password Field ---
            TextField(
              controller: _passwordController,
              obscureText: !_isPasswordVisible1,
              style: GoogleFonts.lexend(color: textPrimary),
              decoration: InputDecoration(
                hintText: "Yeni Şifre",
                hintStyle: GoogleFonts.lexend(color: textSecondary),
                filled: true,
                fillColor: inputBackground,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 18,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: primaryColor, width: 2),
                ),
                suffixIcon: IconButton(
                  icon: Icon(
                    _isPasswordVisible1
                        ? Icons.visibility
                        : Icons.visibility_off,
                    color: textSecondary,
                  ),
                  onPressed: () {
                    setState(() {
                      _isPasswordVisible1 = !_isPasswordVisible1;
                    });
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),

            // --- Confirm Password Field ---
            TextField(
              controller: _confirmPasswordController,
              obscureText: !_isPasswordVisible2,
              style: GoogleFonts.lexend(color: textPrimary),
              decoration: InputDecoration(
                hintText: "Yeni Şifre (Tekrar)",
                hintStyle: GoogleFonts.lexend(color: textSecondary),
                filled: true,
                fillColor: inputBackground,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 18,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: primaryColor, width: 2),
                ),
                suffixIcon: IconButton(
                  icon: Icon(
                    _isPasswordVisible2
                        ? Icons.visibility
                        : Icons.visibility_off,
                    color: textSecondary,
                  ),
                  onPressed: () {
                    setState(() {
                      _isPasswordVisible2 = !_isPasswordVisible2;
                    });
                  },
                ),
              ),
            ),
            const SizedBox(height: 40),

            // --- Update Password Button ---
            GestureDetector(
              onTap: () {
                // TODO: add your password update logic
                final newPass = _passwordController.text.trim();
                final confirm = _confirmPasswordController.text.trim();
                if (newPass.isEmpty || confirm.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Lütfen tüm alanları doldurun."),
                    ),
                  );
                } else if (newPass != confirm) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Şifreler uyuşmuyor.")),
                  );
                } else if (newPass.length < 8) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Şifre en az 8 karakter olmalıdır."),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Şifre başarıyla güncellendi!"),
                    ),
                  );
                }
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 56,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: primaryColor,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: primaryColor.withOpacity(0.4),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    "Şifreyi Güncelle",
                    style: GoogleFonts.lexend(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }
}
