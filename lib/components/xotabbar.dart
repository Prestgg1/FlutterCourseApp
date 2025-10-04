import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class XoBottomNavBar extends StatelessWidget {
  const XoBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      _NavItem("Ana Səhifə", Icons.home, "/"),
      _NavItem("Dərslər", Icons.smart_display, "/dersler"),
      _NavItem("Profil", Icons.person, "/profile"),
      _NavItem("Parametrlər", Icons.settings, "/settings"),
    ];

    // ✅ Aktiv route-u tapırıq
    final currentLocation = GoRouterState.of(context).uri.path;

    // ✅ Aktiv index-i təyin edirik
    int currentIndex = 0;
    for (int i = 0; i < items.length; i++) {
      if (currentLocation == items[i].route) {
        currentIndex = i;
        break;
      }
    }

    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: (index) {
        if (currentLocation != items[index].route) {
          context.go(items[index].route); // ✅ go_router ilə keçid
        }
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
