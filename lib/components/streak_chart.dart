/// ----------------------
/// 3) STREAK / CALENDAR-LIKE CHART
/// ----------------------
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:xoacaedemyflutter/components/profile_card.dart';

class StreakChart extends StatelessWidget {
  // true -> worked day (fire), false -> rest day (snowflake)
  final List<bool> days;
  final List<String> dayLabels; // short labels e.g. ['Pzt','Sal',...]
  final String monthLabel;

  const StreakChart({
    Key? key,
    required this.days,
    required this.dayLabels,
    required this.monthLabel,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // ensure labels length equals columns (7)
    final int columns = 7;
    // we will render dayLabels above each column in first row if provided
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // header with month + legend
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              monthLabel,
              style: GoogleFonts.lexend(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.grey[800],
              ),
            ),
            Row(
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.local_fire_department,
                      color: kPrimary,
                      size: 18,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      "Çalışılan gün",
                      style: GoogleFonts.lexend(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 12),
                Row(
                  children: [
                    Icon(Icons.ac_unit, color: Colors.blue[300], size: 18),
                    const SizedBox(width: 6),
                    Text(
                      "Boş gün",
                      style: GoogleFonts.lexend(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 12),
        // day labels row (Pzt, Sal, ...)
        SizedBox(
          height: 28,
          child: Row(
            children: List.generate(
              columns,
              (i) => Expanded(
                child: Center(
                  child: Text(
                    dayLabels.length > i ? dayLabels[i] : '',
                    style: GoogleFonts.lexend(
                      fontSize: 11,
                      color: Colors.grey[500],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        // grid of icons (shrink wrapped)
        GridView.count(
          crossAxisCount: columns,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          childAspectRatio: 1,
          children: List.generate(days.length, (index) {
            final bool worked = days[index];
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  worked ? Icons.local_fire_department : Icons.ac_unit,
                  color: worked ? kPrimary : Colors.blue[300],
                  size: 22,
                ),
              ],
            );
          }),
        ),
      ],
    );
  }
}
