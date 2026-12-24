import 'package:flutter/material.dart';

void main() => runApp(const DivaStarApp());

const purple = Color(0xFF241044);
const gold = Color(0xFFFFD36A);

class DivaStarApp extends StatelessWidget {
  const DivaStarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DIVA STAR',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: purple,
        colorScheme: ColorScheme.fromSeed(
          seedColor: gold,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'DIVA STAR',
          style: TextStyle(
            color: gold,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF180A2D),
        leading: const Icon(Icons.mic, color: gold),
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF6036A0),
                  Color(0xFF241044),
                ],
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.star, color: gold, size: 40),
                SizedBox(height: 15),
                Text(
                  'صوتك يستاهل النجومية',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text('غنّي، سجّل، وشارك صوتك مع العالم'),
              ],
            ),
          ),
          const SizedBox(height: 25),
          const Text(
            'اكتشف DIVA STAR',
            style: TextStyle(
              fontSize: 21,
              color: gold,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          feature(Icons.library_music, 'مكتبة الأغاني'),
          feature(Icons.mic, 'ابدأ الغناء'),
          feature(Icons.people, 'الغرف الصوتية'),
          feature(Icons.record_voice_over, 'ديو مع الأصدقاء'),
          feature(Icons.emoji_events, 'المسابقات والترتيب'),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF180A2D),
        selectedIndex: tab,
        onDestinationSelected: (i) {
          setState(() => tab = i);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home),
            label: 'الرئيسية',
          ),
          NavigationDestination(
            icon: Icon(Icons.music_note),
            label: 'الأغاني',
          ),
          NavigationDestination(
            icon: Icon(Icons.mic),
            label: 'غنّي',
          ),
          NavigationDestination(
            icon: Icon(Icons.groups),
            label: 'الغرف',
          ),
          NavigationDestination(
            icon: Icon(Icons.person),
            label: 'حسابي',
          ),
        ],
      ),
    );
  }

  Widget feature(IconData icon, String title) {
    return Card(
      color: const Color(0xFF32185A),
      child: ListTile(
        leading: Icon(icon, color: gold, size: 30),
        title: Text(title),
        trailing: const Icon(
          Icons.chevron_right,
          color: gold,
        ),
      ),
    );
  }
}
