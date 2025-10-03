import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class XoBottomNavBar extends StatelessWidget {
  final int currentIndex;

  const XoBottomNavBar({super.key, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    final items = [
      _NavItem("Ana Sayfa", Icons.home, "/"),
      _NavItem("Dersler", Icons.smart_display, "/dersler"),
      _NavItem("Profil", Icons.person, "/profil"),
      _NavItem("Ayarlar", Icons.settings, "/ayarlar"),
    ];

    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: (index) {
        context.go(items[index].route); // ✅ go_router ilə keçid
      },
      backgroundColor: const Color(0xFFFCF9F4),
      type: BottomNavigationBarType.fixed,
      elevation: 8,
      selectedItemColor: const Color(0xFFEDA516), // ✅ primary color
      unselectedItemColor: Colors.grey.shade600,
      selectedLabelStyle: const TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 12,
        letterSpacing: 0.5,
      ),
      unselectedLabelStyle: const TextStyle(
        fontWeight: FontWeight.w500,
        fontSize: 12,
        letterSpacing: 0.5,
      ),
      items: items.map((item) {
        return BottomNavigationBarItem(
          icon: Icon(item.icon),
          label: item.label,
        );
      }).toList(),
    );
  }
}

class _NavItem {
  final String label;
  final IconData icon;
  final String route;

  _NavItem(this.label, this.icon, this.route);
}
