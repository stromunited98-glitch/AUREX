import 'package:flutter/material.dart';

void main() => runApp(const AurexApp());

const bg = Color(0xFF090812);
const panel = Color(0xFF171326);
const purple = Color(0xFF9B72FF);
const muted = Color(0xFFAAA4BC);

class AurexApp extends StatelessWidget {
  const AurexApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AUREX',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: bg,
        colorScheme: ColorScheme.fromSeed(seedColor: purple, brightness: Brightness.dark),
        textTheme: ThemeData.dark().textTheme.apply(fontFamily: 'Roboto'),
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
  final List<bool> done = [false, false, false, false];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(index: tab, children: [
          _home(),
          _guides(),
          _progress(),
          _profile(),
        ]),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF110E1C),
        indicatorColor: purple.withOpacity(.22),
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.grid_view_rounded), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.auto_awesome_outlined), label: 'Guides'),
          NavigationDestination(icon: Icon(Icons.track_changes), label: 'Progress'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _home() => ListView(
    padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
    children: [
      Row(children: [
        Container(width: 42, height: 42, decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14), gradient: const LinearGradient(colors: [purple, Color(0xFF5731B5)])),
          child: const Icon(Icons.bolt_rounded, color: Colors.white, size: 25)),
        const SizedBox(width: 11),
        const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('AUREX', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, letterSpacing: 2.5)),
          Text('YOUR GROOMING COMPANION', style: TextStyle(fontSize: 9, color: muted, letterSpacing: 1.3)),
        ]),
        const Spacer(),
        const CircleAvatar(backgroundColor: panel, child: Icon(Icons.person_outline, color: purple)),
      ]),
      const SizedBox(height: 28),
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight,
            colors: [Color(0xFF302052), Color(0xFF171326), Color(0xFF12101C)]),
          border: Border.all(color: purple.withOpacity(.35)),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('LEVEL UP YOUR ROUTINE', style: TextStyle(color: Color(0xFFD9C9FF), fontSize: 10, letterSpacing: 1.6, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          const Text('Build habits.\\nFeel confident.', style: TextStyle(fontSize: 28, height: 1.12, fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          const Text('Practical grooming ideas and self-care guidance, without appearance rankings.', style: TextStyle(color: muted, height: 1.4)),
          const SizedBox(height: 17),
          FilledButton.icon(onPressed: () => setState(() => tab = 1),
            style: FilledButton.styleFrom(backgroundColor: purple, foregroundColor: Colors.white),
            icon: const Icon(Icons.arrow_forward_rounded, size: 18), label: const Text('Explore guides')),
        ]),
      ),
      const SizedBox(height: 25),
      const Text('YOUR TOOLKIT', style: TextStyle(fontSize: 12, letterSpacing: 1.5, color: muted, fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      _feature(Icons.face_retouching_natural, 'Face & features', 'Learn neutral face-feature terminology', () => _info('Face & features', 'This section will explain common facial-feature terms in a neutral, educational way. It will not rate attractiveness or rank people.')),
      _feature(Icons.spa_outlined, 'Skin guide', 'Simple, gentle skincare basics', () => _info('Skin guide', 'Start with gentle cleansing, a basic moisturiser, and daytime sun protection. Avoid harsh DIY treatments.')),
      _feature(Icons.content_cut_rounded, 'Hair guide', 'Explore styles and hair-care tips', () => _info('Hair guide', 'Find hairstyle inspiration and learn basic hair-care habits. Choose styles that feel comfortable to you.')),
      _feature(Icons.checklist_rounded, 'Daily routine', 'Keep track of small habits', () => setState(() => tab = 2)),
      const SizedBox(height: 18),
      Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(16)),
        child: const Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(Icons.lock_outline, color: purple, size: 19), SizedBox(width: 10),
          Expanded(child: Text('Privacy first: this demo does not upload, analyse, or store photos.', style: TextStyle(color: muted, fontSize: 12, height: 1.4))),
        ])),
    ],
  );

  Widget _feature(IconData icon, String title, String sub, VoidCallback tap) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Material(color: panel, borderRadius: BorderRadius.circular(17), child: InkWell(
      borderRadius: BorderRadius.circular(17), onTap: tap,
      child: Padding(padding: const EdgeInsets.all(15), child: Row(children: [
        Container(width: 43, height: 43, decoration: BoxDecoration(color: purple.withOpacity(.14), borderRadius: BorderRadius.circular(13)), child: Icon(icon, color: purple)),
        const SizedBox(width: 13), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(height: 4), Text(sub, style: const TextStyle(color: muted, fontSize: 11)),
        ])), const Icon(Icons.chevron_right_rounded, color: muted),
      ])),
    )),
  );

  Widget _guides() => ListView(padding: const EdgeInsets.all(20), children: [
    const Text('Guides', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
    const SizedBox(height: 6), const Text('Small, realistic steps for self-care.', style: TextStyle(color: muted)),
    const SizedBox(height: 22),
    _guideCard(Icons.spa, 'Skin basics', 'Keep it gentle: avoid scrubbing, picking, or mixing lots of products.', 'Cleanse gently, moisturise if needed, and use sunscreen in the daytime.'),
    _guideCard(Icons.face, 'Hair & style', 'Explore cuts based on your hair texture and daily routine.', 'Save a few reference photos and discuss maintenance with your barber.'),
    _guideCard(Icons.water_drop_outlined, 'Everyday habits', 'Build a routine that supports general wellbeing.', 'Stay hydrated, sleep regularly, and choose habits you can maintain.'),
    _guideCard(Icons.shield_outlined, 'Healthy mindset', 'Your appearance does not define your value.', 'Avoid comparing your face with edited photos or online rating scales.'),
  ]);

  Widget _guideCard(IconData icon, String title, String subtitle, String detail) => Container(
    margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.all(17),
    decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(18)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(icon, color: purple, size: 25), const SizedBox(height: 12),
      Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      const SizedBox(height: 5), Text(subtitle, style: const TextStyle(color: muted, fontSize: 12, height: 1.4)),
      const SizedBox(height: 10), Text(detail, style: const TextStyle(fontSize: 12, height: 1.45)),
    ]),
  );

  Widget _progress() => ListView(padding: const EdgeInsets.all(20), children: [
    const Text('Daily routine', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
    const SizedBox(height: 6), const Text('Tick off habits at your own pace.', style: TextStyle(color: muted)),
    const SizedBox(height: 22),
    ...List.generate(4, (i) {
      const labels = ['Gentle morning cleanse', 'Daytime sun protection', 'Take a screen break', 'Prepare for a regular bedtime'];
      return CheckboxListTile(
        value: done[i], onChanged: (v) => setState(() => done[i] = v ?? false),
        activeColor: purple, tileColor: panel, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
        title: Text(labels[i], style: const TextStyle(fontSize: 13)),
      );
    }),
    const SizedBox(height: 14),
    Text('${done.where((v) => v).length} of 4 habits checked today', style: const TextStyle(color: muted, fontSize: 12)),
  ]);

  Widget _profile() => ListView(padding: const EdgeInsets.all(20), children: [
    const Text('Profile', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
    const SizedBox(height: 18),
    Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(20)),
      child: const Column(children: [
        CircleAvatar(radius: 34, backgroundColor: Color(0xFF33234F), child: Icon(Icons.person, color: purple, size: 34)),
        SizedBox(height: 12), Text('Welcome to AUREX', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        SizedBox(height: 5), Text('Your private self-care space', style: TextStyle(color: muted, fontSize: 12)),
      ])),
    const SizedBox(height: 14),
    _feature(Icons.info_outline, 'About AUREX', 'A grooming and self-care companion', () => _info('About AUREX', 'AUREX is a starter demo. It currently contains educational guides and a local habit checklist. AI features and accounts are not implemented.')),
    _feature(Icons.privacy_tip_outlined, 'Privacy', 'No photo upload in this demo', () => _info('Privacy', 'This version does not request camera or photo permissions and does not send personal information to a server.')),
  ]);

  void _info(String title, String body) => showDialog(context: context, builder: (_) => AlertDialog(
    backgroundColor: panel, title: Text(title), content: Text(body, style: const TextStyle(color: muted, height: 1.45)),
    actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close'))],
  ));
}
