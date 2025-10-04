// lib/pages/profile_page.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Rəng / theme sabitləri
const Color kPrimary = Color(0xFFEDA516);
const Color kBackground = Color(0xFFFCF9F4);
const Color kTextPrimary = Color(0xFF1C1C1C);
const Color kTextSecondary = Color(0xFF997E4D);
const Color kInputBg = Color(0xFFF3EFE7);

class ProfileHeader extends StatelessWidget {
  final String avatarUrl;
  final String name;
  final String username;
  const ProfileHeader({
    super.key,
    required this.avatarUrl,
    required this.name,
    required this.username,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // avatar + badge
        Stack(
          clipBehavior: Clip.none,
          children: [
            CircleAvatar(radius: 56, backgroundImage: NetworkImage(avatarUrl)),
            Positioned(
              right: -4,
              bottom: -6,
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: kPrimary,
                  shape: BoxShape.circle,
                  border: Border.all(color: kBackground, width: 4),
                ),
                child: const Center(
                  child: Icon(
                    Icons.local_fire_department,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),
        Text(
          name,
          style: GoogleFonts.lexend(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: kTextPrimary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          username,
          style: GoogleFonts.lexend(fontSize: 14, color: Colors.grey[600]),
        ),
      ],
    );
  }
}
