import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:xoacaedemyflutter/components/profile_card.dart';

/// ----------------------
/// 2) STATS GRID (Kurs / Sıralama / Seri)
/// ----------------------

class StatsGrid extends StatelessWidget {
  final int courses;
  final String ranking;
  final String streak;
  const StatsGrid({
    Key? key,
    required this.courses,
    required this.ranking,
    required this.streak,
  }) : super(key: key);

  Widget _statItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.lexend(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: kTextPrimary,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: GoogleFonts.lexend(fontSize: 12, color: Colors.grey[600]),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: _statItem(courses.toString(), "Kurs")),
        Expanded(child: _statItem(ranking, "Sıralama")),
        Expanded(child: _statItem(streak, "Seri")),
      ],
    );
  }
}
