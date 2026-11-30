import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        brightness: Brightness.light,
        fontFamily: 'Inter',
        scaffoldBackgroundColor: Color(0xFFF8FAFC),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: ProfileDemo());
  }
}

class ProfileDemo extends StatelessWidget {
  const ProfileDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 390,
        child: ListView(
          padding: EdgeInsets.fromLTRB(24, 44, 24, 36),
          children: [
            // 1. TopBar
            SizedBox(
              height: 48,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  topIcon(Icons.arrow_back_ios_new),
                  Text(
                    'Profile',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  topIcon(Icons.share),
                ],
              ),
            ),
            SizedBox(height: 24),

            // 2. Profile Header
            Column(
              children: [
                Stack(
                  children: [
                    Container(
                      width: 140,
                      height: 140,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(70),
                        border: Border.all(color: Color(0xFFE2E8F0), width: 3),
                      ),
                    ),
                    Positioned(
                      top: 3,
                      left: 3,
                      child: Container(
                        width: 134,
                        height: 134,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(67),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 6,
                      left: 6,
                      child: Container(
                        width: 128,
                        height: 128,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(64),
                          image: const DecorationImage(
                            image: AssetImage("images/avatar.png"),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 102,
                      left: 102,
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: Color(0xFF0284C7),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.white, width: 3),
                        ),
                        child: Icon(Icons.check, color: Colors.white, size: 16),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Text(
                  'Alex Rivers',
                  style: TextStyle(
                    fontSize: 24,
                    height: 29 / 24,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF0F172A),
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Lead Mobile Engineer',
                  style: TextStyle(
                    fontSize: 15,
                    height: 18 / 15,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF64748B),
                  ),
                ),
                SizedBox(height: 8),
                Container(
                  width: 134,
                  height: 30,
                  decoration: BoxDecoration(
                    color: Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Color(0xFFE2E8F0)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.location_on,
                        size: 14,
                        color: Color(0xFF475569),
                      ),
                      SizedBox(width: 6),
                      Text(
                        'Tokyo, Japan',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF475569),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 24),

            // 3. Stats Card
            Container(
              height: 78,
              padding: EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Color(0xFFF1F5F9)),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x0D0F1729),
                    offset: Offset(0, 8),
                    blurRadius: 18,
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(child: statItem('148', 'Projects')),
                  SizedBox(
                    height: 28,
                    child: VerticalDivider(
                      width: 1,
                      thickness: 1,
                      color: Color(0xFFE2E8F0),
                    ),
                  ),
                  Expanded(child: statItem('9 Yrs', 'Experience')),
                  SizedBox(
                    height: 28,
                    child: VerticalDivider(
                      width: 1,
                      thickness: 1,
                      color: Color(0xFFE2E8F0),
                    ),
                  ),
                  Expanded(child: statItem('4.9', 'Rating')),
                ],
              ),
            ),
            SizedBox(height: 24),

            // 4. About Me
            Container(
              constraints: BoxConstraints(minHeight: 113),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  sectionTitle('About Me'),
                  SizedBox(height: 8),
                  Text(
                    'Passionate Lead Mobile Engineer specialized in '
                    'Flutter, Dart, and building high-performance cross-platform '
                    'applications. Focused on elegant architecture, intuitive UX, '
                    'and design systems.',
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.5,
                      color: Color(0xFF475569),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24),

            // 5. Skills & Expertise
            Container(
              constraints: BoxConstraints(minHeight: 105),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  sectionTitle('Skills & Expertise'),
                  SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      skillItem(
                        'Flutter',
                        Icons.flutter_dash,
                        Color(0xFFE0F2FE),
                        Color(0xFF0369A1),
                      ),
                      skillItem(
                        'Dart',
                        Icons.code,
                        Color(0xFFDCFCE7),
                        Color(0xFF15803D),
                      ),
                      skillItem(
                        'Clean Arch',
                        Icons.layers,
                        Color(0xFFFFE4E6),
                        Color(0xFFBE123C),
                      ),
                      skillItem(
                        'UI/UX',
                        Icons.design_services,
                        Color(0xFFF3E8FF),
                        Color(0xFF7E22CE),
                      ),
                      skillItem(
                        'Firebase',
                        Icons.local_fire_department,
                        Color(0xFFFEF3C7),
                        Color(0xFFB45309),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 24),

            // 6. Featured Projects
            Container(
              constraints: BoxConstraints(minHeight: 185),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  sectionTitle('Featured Projects'),
                  SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: projectItem(
                          'images/project_eshop.png',
                          'E-Shop Flutter',
                          'Mobile App • 2026',
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: projectItem(
                          'images/project.png',
                          'Crypto Vault',
                          'Finance • Clean Arch',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 24),

            // 7. Contact Card
            Container(
              height: 192,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Color(0xFFE2E8F0)),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x0A0F1729),
                    offset: Offset(0, 4),
                    blurRadius: 12,
                  ),
                ],
              ),
              child: Column(
                children: [
                  Expanded(
                    child: contactItem(
                      Icons.alternate_email,
                      'Contact Information',
                      true,
                    ),
                  ),
                  Divider(height: 1, color: Color(0xFFF1F5F9)),
                  Expanded(
                    child: contactItem(
                      Icons.email,
                      'alex.rivers@email.com',
                      false,
                    ),
                  ),
                  Divider(height: 1, color: Color(0xFFF1F5F9)),
                  Expanded(
                    child: contactItem(
                      Icons.phone,
                      '+81 (90) 1234-5678',
                      false,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Các widget dùng chung
  Widget topIcon(IconData icon) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Color(0xFFE2E8F0)),
      ),
      child: Icon(icon, size: 20, color: Color(0xFF0F172A)),
    );
  }

  Widget sectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 18,
        height: 21 / 18,
        fontWeight: FontWeight.w700,
        color: Color(0xFF0F172A),
      ),
    );
  }

  Widget statItem(String number, String title) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          number,
          style: TextStyle(
            fontSize: 20,
            height: 24 / 20,
            fontWeight: FontWeight.w700,
            color: Color(0xFF0F172A),
          ),
        ),
        SizedBox(height: 4),
        Text(
          title,
          style: TextStyle(
            fontSize: 12,
            height: 15 / 12,
            fontWeight: FontWeight.w500,
            color: Color(0xFF64748B),
          ),
        ),
      ],
    );
  }

  Widget skillItem(String title, IconData icon, Color bg, Color color) {
    return Container(
      height: 32,
      padding: EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          SizedBox(width: 6),
          Text(
            title,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget projectItem(String image, String title, String subtitle) {
    return Container(
      height: 145,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            image,
            width: double.infinity,
            height: 86,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF0F172A),
                  ),
                ),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget contactItem(IconData icon, String title, bool bold) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 16),
      leading: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, size: 18, color: Color(0xFF475569)),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
          color: bold ? Color(0xFF0F172A) : Color(0xFF475569),
        ),
      ),
      trailing: Icon(Icons.chevron_right, size: 18, color: Color(0xFF64748B)),
    );
  }
}
