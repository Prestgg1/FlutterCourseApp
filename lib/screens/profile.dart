import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:xoacaedemyflutter/components/SkillChips.dart';
import 'package:xoacaedemyflutter/components/profile_card.dart';
import 'package:xoacaedemyflutter/components/sociallinks.dart';
import 'package:xoacaedemyflutter/components/stats_grid.dart';
import 'package:xoacaedemyflutter/components/streak_chart.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  final String demoAvatar =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuCdwr6BDEZXlRHi_8WWkZSPiOFa2PNGNzAcc9ZImmr_PhVdA_d-xlwAcVqDahR2xv4E3YlyNmpEW2x1cgWgDL7p-POnXKGY0aaiSZs5RdY6RtHk_0fUahpTK__227JWmLzvwCo2bpvflGB0m16zuUYJxao9QlvUy310p2JgQ0MnHTp0pKeK3hgiC_KwpsViEVsybRhH2QGfjwfTEiPiQ-c2eVh45ErMbhZa0rMC2zfbeqGhSndpUya04oTCvMZBRkIx4hszPF6W0VQ';

  @override
  Widget build(BuildContext context) {
    final List<bool> sampleDays = [
      false,
      true,
      true,
      false,
      true,
      true,
      true,
      false,
      false,
      true,
      true,
      true,
      false,
      true,
    ];
    final List<String> weekdayShort = [
      'Pzt',
      'Sal',
      'Çar',
      'Per',
      'Cum',
      'Cmt',
      'Paz',
    ];

    return /* Scaffold(
      backgroundColor: kBackground,
      appBar: AppBar(
        backgroundColor: kBackground.withOpacity(0.85),
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Profil',
          style: GoogleFonts.lexend(
            color: kTextPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.settings, color: Colors.black54),
          ),
        ],
      ),
      body: */ SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 6),
            ProfileHeader(
              avatarUrl: demoAvatar,
              name: 'Aslı Yılmaz',
              username: '@asliyilmaz',
            ),
            const SizedBox(height: 22),
            StatsGrid(courses: 12, ranking: '#3', streak: '15g'),
            const SizedBox(height: 20),
            // Seri Grafiği container
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.03),
                    blurRadius: 6,
                  ),
                ],
              ),
              child: StreakChart(
                days: sampleDays,
                dayLabels: weekdayShort,
                monthLabel: 'Haziran',
              ),
            ),
            const SizedBox(height: 20),
            // Yetenekler
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Yetenekler',
                style: GoogleFonts.lexend(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: kTextPrimary,
                ),
              ),
            ),
            const SizedBox(height: 8),
            SkillsChips(
              skills: const [
                'Proje Yönetimi',
                'Liderlik',
                'İletişim',
                'Zaman Yönetimi',
                'Stratejik Planlama',
              ],
            ),
            const SizedBox(height: 20),

            // Sosyal medya listesi
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Sosyal Medya',
                style: GoogleFonts.lexend(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: kTextPrimary,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Column(
              children: [
                SocialLinkItem(
                  imageUrl:
                      'https://lh3.googleusercontent.com/aida-public/AB6AXuBxB2RcaqCvS2H1dQA1Z_6qYaHJ0dwkkwiO728ZexfTiVMO5YgUVpaZex6pAuAviSN0zvCQnVqVVqtzWz1YdZNkAas1TLMlPZhwWWkxNvHemcUhqHzi0Aoj4KsZSJFyYyCiQ-6vdR5XrdEXNKl1TPvoHh6q6b5cpOQH7ck-IYv0Tbe2D8q1V5PkspTaszUARrZZqEyUlnNgRSEJd1ezqlQLZyda3Dhz8svFRAQnPQj4MQORPiTbeV0NbK92HVWwDGNwlp4Qmgfr0Ao',
                  label: 'linkedin.com/in/asliyilmaz',
                ),
                const SizedBox(height: 8),
                SocialLinkItem(
                  imageUrl:
                      'https://lh3.googleusercontent.com/aida-public/AB6AXuBnNb_zZv8EMLN6JcfkmJndR0vOge1wwq8PmVrbyKCvK7LUJWqecwwFHd43yzRXnZCeIkERMe0nbn6szlzkI3kA35iUjoDw3yxoxDObKABZ0S4PxHOMZ4XHgLA6h1ng5nRUtHglUmVsv1pbH09nymtN7IhJyZ3x3oK3aX6zOC5oKqzcNWJTna85JVLo2JPIsgYqNkcR6GsXvYJmy2K4ZV9Mj8NXSsug4-PgDhAdXrw_cN4hBVwsPX5opXvk5949wA911rt7Rtce_Gk',
                  label: 'twitter.com/asliyilmaz',
                ),
                const SizedBox(height: 8),
                SocialLinkItem(
                  imageUrl:
                      'https://lh3.googleusercontent.com/aida-public/AB6AXuDdZtyb_oTkBOoyY1FIipGd_J5rv1YTj0cLOmMcqUZRBg1RFJvkyoUdAMEvTXLVOwGX86bwMtTm1gy3eSJk2EK7UDqNhCJPbQrqw-BSirk_9K41Nfz9U42P2hueq54yzGJBlBUr5vP-AbfhmBbNtahuKiV106a5xqg7kk1AkhHWPyPI_VfEBm4LA6UgHvW5fbofqlxTxEbOVVDwhRJw7lcm3_5wN07C1SFX8Ss0tuy_M1_cn1xPMXY0jgjhhJlATP81qPovSbcvcP4',
                  label: 'asliyilmaz.com',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
