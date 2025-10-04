import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class OtpVerificationPage extends StatelessWidget {
  const OtpVerificationPage({super.key});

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
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: TextButton.icon(
          style: TextButton.styleFrom(foregroundColor: textPrimary),
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new, size: 18),
          label: Text(
            "Geri",
            style: GoogleFonts.lexend(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Container(
                      color: backgroundColor,
                      padding: const EdgeInsets.all(24),
                      child: Stack(
                        children: [
                          // --- Main Content ---
                          Center(
                            child: SingleChildScrollView(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  // Logo
                                  Container(
                                    width: 80,
                                    height: 80,
                                    decoration: const BoxDecoration(
                                      color: primaryColor,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.phonelink_lock,
                                      color: Colors.white,
                                      size: 40,
                                    ),
                                  ),
                                  const SizedBox(height: 24),

                                  // Title
                                  Text(
                                    "Doğrulama Kodu",
                                    style: GoogleFonts.lexend(
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold,
                                      color: textPrimary,
                                    ),
                                  ),
                                  const SizedBox(height: 8),

                                  // Subtitle
                                  Text(
                                    "Lütfen e-posta adresinize gönderilen 6 haneli doğrulama kodunu girin.",
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.notoSans(
                                      color: textSecondary,
                                      fontSize: 14,
                                    ),
                                  ),
                                  const SizedBox(height: 40),

                                  // OTP Inputs
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: List.generate(6, (index) {
                                      return Container(
                                        width: 48,
                                        height: 64,
                                        margin: const EdgeInsets.symmetric(
                                          horizontal: 4,
                                        ),
                                        child: TextField(
                                          textAlign: TextAlign.center,
                                          maxLength: 1,
                                          keyboardType: TextInputType.number,
                                          style: GoogleFonts.lexend(
                                            fontSize: 22,
                                            fontWeight: FontWeight.bold,
                                            color: textPrimary,
                                          ),
                                          decoration: InputDecoration(
                                            counterText: "",
                                            filled: true,
                                            fillColor: inputBackground,
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: const BorderSide(
                                                color: primaryColor,
                                                width: 2,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color: Colors.transparent,
                                                width: 2,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                          ),
                                        ),
                                      );
                                    }),
                                  ),
                                  const SizedBox(height: 40),

                                  // Verify Button
                                  GestureDetector(
                                    onTap: () {},
                                    child: AnimatedContainer(
                                      duration: const Duration(
                                        milliseconds: 200,
                                      ),
                                      height: 56,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        color: primaryColor,
                                        borderRadius: BorderRadius.circular(12),
                                        boxShadow: [
                                          BoxShadow(
                                            color: primaryColor.withOpacity(
                                              0.4,
                                            ),
                                            blurRadius: 8,
                                            offset: const Offset(0, 3),
                                          ),
                                        ],
                                      ),
                                      child: Center(
                                        child: Text(
                                          "Doğrula",
                                          style: GoogleFonts.lexend(
                                            color: Colors.white,
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 40),

                                  // Footer
                                  Column(
                                    children: [
                                      Text(
                                        "Kodu almadınız mı? 00:30",
                                        style: GoogleFonts.notoSans(
                                          color: textSecondary,
                                          fontSize: 14,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      TextButton(
                                        onPressed: () {},
                                        child: Text(
                                          "Kodu Yeniden Gönder",
                                          style: GoogleFonts.lexend(
                                            color: primaryColor,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
