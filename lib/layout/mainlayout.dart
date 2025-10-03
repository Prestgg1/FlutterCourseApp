import 'package:flutter/material.dart';

class HomeLayout extends StatefulWidget {
  const HomeLayout({super.key});

  @override
  State<HomeLayout> createState() => _HomeLayoutState();
}

class _HomeLayoutState extends State<HomeLayout> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCF9F4),
      appBar: AppBar(
        title: const Text(
          "XoAcademy",
          style: TextStyle(
            color: Color(0xFF1C1C1C),
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        backgroundColor: const Color(0xFFFCF9F4).withOpacity(0.8),
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.notifications_outlined,
              color: Colors.black87,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Devam Eden Dersler
            const SectionTitle("Devam Eden Dersler"),
            const SizedBox(height: 8),
            SizedBox(
              height: 200,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  CourseProgressCard(
                    title: "Proje Yönetimi Temelleri",
                    progress: 0.3,
                    imageUrl: "https://picsum.photos/300/200?1",
                  ),
                  CourseProgressCard(
                    title: "Liderlik ve İletişim",
                    progress: 0.5,
                    imageUrl: "https://picsum.photos/300/200?2",
                  ),
                  CourseProgressCard(
                    title: "Zaman Yönetimi Teknikleri",
                    progress: 0.2,
                    imageUrl: "https://picsum.photos/300/200?3",
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Yeni Eklenen Dersler
            const SectionTitle("Yeni Eklenen Dersler"),
            const SizedBox(height: 8),
            const NewCourseCard(
              title: "Stratejik Planlama",
              duration: "3 saat 15 dakika",
              imageUrl: "https://picsum.photos/150/150?4",
            ),
            const SizedBox(height: 12),
            const NewCourseCard(
              title: "Takım Dinamikleri",
              duration: "2 saat 45 dakika",
              imageUrl: "https://picsum.photos/150/150?5",
            ),

            const SizedBox(height: 24),

            // Önerilen Dersler
            const SectionTitle("Önerilen Dersler"),
            const SizedBox(height: 8),
            SizedBox(
              height: 180,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  RecommendedCard(
                    title: "Müzakere Becerileri",
                    imageUrl: "https://picsum.photos/200/200?6",
                  ),
                  RecommendedCard(
                    title: "Sunum Teknikleri",
                    imageUrl: "https://picsum.photos/200/200?7",
                  ),
                  RecommendedCard(
                    title: "Karar Verme",
                    imageUrl: "https://picsum.photos/200/200?8",
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFFFCF9F4).withOpacity(0.8),
        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xFFEDA516),
        unselectedItemColor: Colors.grey[600],
        onTap: (index) {
          setState(() => _selectedIndex = index);
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "Ana Sayfa",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.smart_display_outlined),
            label: "Dersler",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Profil",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            label: "Ayarlar",
          ),
        ],
      ),
    );
  }
}

// ---------- WIDGETLAR ----------

class SectionTitle extends StatelessWidget {
  final String text;
  const SectionTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: Color(0xFF1C1C1C),
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

class CourseProgressCard extends StatelessWidget {
  final String title;
  final double progress;
  final String imageUrl;

  const CourseProgressCard({
    super.key,
    required this.title,
    required this.progress,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              imageUrl,
              height: 120,
              width: 220,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          LinearProgressIndicator(
            value: progress,
            color: const Color(0xFFEDA516),
            backgroundColor: Colors.grey[300],
            borderRadius: BorderRadius.circular(10),
          ),
          const SizedBox(height: 4),
          Text(
            "%${(progress * 100).round()} tamamlandı",
            style: TextStyle(color: Colors.grey[600], fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class NewCourseCard extends StatelessWidget {
  final String title;
  final String duration;
  final String imageUrl;

  const NewCourseCard({
    super.key,
    required this.title,
    required this.duration,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              imageUrl,
              width: 90,
              height: 90,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Yeni",
                  style: TextStyle(
                    color: Color(0xFFEDA516),
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(duration, style: TextStyle(color: Colors.grey[600])),
              ],
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.play_arrow, color: Colors.black54),
          ),
        ],
      ),
    );
  }
}

class RecommendedCard extends StatelessWidget {
  final String title;
  final String imageUrl;

  const RecommendedCard({
    super.key,
    required this.title,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              imageUrl,
              height: 120,
              width: 140,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 6),
          Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
          Text(
            "Önerilen",
            style: TextStyle(color: Colors.grey[600], fontSize: 12),
          ),
        ],
      ),
    );
  }
}
