import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:xoacaedemyflutter/servives/auth/authbloc.dart';
import 'package:xoacaedemyflutter/servives/auth/authevent.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFFEDA516);
    const bgColor = Color(0xFFFCF9F4);

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(color: bgColor.withOpacity(0.8)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Geri Butonu
              IconButton(
                icon: const Icon(
                  Icons.arrow_back_ios_new,
                  color: Colors.black87,
                ),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
              Text(
                "Ayarlar",
                style: GoogleFonts.lexend(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1C1C1C),
                ),
              ),
              const SizedBox(width: 40),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildSectionTitle("Hesab"),
              _buildCard(
                children: [
                  _buildListItem(Icons.person, "Profili Redaktə et"),
                  _buildDivider(),
                  _buildListItem(Icons.lock, "Şifrəni Dəyiş"),
                ],
              ),
              const SizedBox(height: 24),

              _buildSectionTitle("Tənzimləmələr"),
              _buildCard(
                children: [
                  _buildListItem(Icons.notifications, "Bildiriş Ayarları"),
                  _buildDivider(),
                  _buildLanguageSelector(primaryColor),
                ],
              ),
              const SizedBox(height: 24),

              _buildSectionTitle("Digər"),
              _buildCard(
                children: [
                  _buildListItem(
                    Icons.logout,
                    "Çıxış",
                    onTap: () {
                      context.read<AuthBloc>().add(AuthLogout());
                      context.go("/");
                    },
                  ),
                  _buildDivider(),
                  _buildListItem(
                    Icons.delete_forever,
                    "Hesabı Sil",
                    color: Colors.red,
                    hoverColor: Colors.red.shade50,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 12, bottom: 6),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.grey,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildCard({required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 6),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildListItem(
    IconData icon,
    String text, {
    Color color = const Color(0xFF1C1C1C),
    Color? hoverColor,
    GestureTapCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      splashColor: hoverColor ?? Colors.grey.shade100,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        child: Row(
          children: [
            Icon(icon, color: Colors.grey.shade700),
            const SizedBox(width: 12),
            Text(
              text,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: color,
                fontSize: 15,
              ),
            ),
            const Spacer(),
            Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Colors.grey.shade400,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return const Divider(height: 1, color: Color(0xFFE9E9E9));
  }

  Widget _buildLanguageSelector(Color primaryColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      child: Row(
        children: [
          Icon(Icons.language, color: Colors.grey.shade700),
          const SizedBox(width: 12),
          const Text(
            "Dil",
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: Color(0xFF1C1C1C),
            ),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: "Azərbaycan",
                icon: const Icon(
                  Icons.expand_more,
                  size: 20,
                  color: Colors.grey,
                ),
                items: const [
                  DropdownMenuItem(
                    value: "Azərbaycan",
                    child: Text("Azərbaycan"),
                  ),
                  DropdownMenuItem(value: "English", child: Text("English")),
                  DropdownMenuItem(value: "Türkçe", child: Text("Türkçe")),
                ],
                onChanged: (_) {},
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
