import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SkillsChips extends StatelessWidget {
  final List<String> skills;
  const SkillsChips({Key? key, required this.skills}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: skills
          .map(
            (s) => Chip(
              backgroundColor: Colors.grey[200],
              label: Text(
                s,
                style: GoogleFonts.lexend(
                  fontSize: 13,
                  color: Colors.grey[800],
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            ),
          )
          .toList(),
    );
  }
}
