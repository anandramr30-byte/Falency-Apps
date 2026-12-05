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
      title: 'Messages & Hubs App',
      theme: ThemeData(
        fontFamily: 'Roboto',
      ),
      home: const HubsScreen(),
    );
  }
}

class HubsScreen extends StatefulWidget {
  const HubsScreen({super.key});

  @override
  State<HubsScreen> createState() => _HubsScreenState();
}

class _HubsScreenState extends State<HubsScreen> {
  String selectedHub = 'Loyalty Hub';

  final List> topics = [
    {'title': 'Project Delta Status Update', 'icon': Icons.change_history, 'hasArrow': true},
    {'title': 'New Product Launch Plan', 'icon': Icons.settings_suggest, 'hasArrow': true},
    {'title': 'Market Trends Analysis', 'icon': Icons.insert_chart_outlined, 'hasArrow': true},
    {'title': 'Team Meeting Agenda', 'icon': Icons.groups_outlined, 'hasArrow': true},
    {'title': 'Content Generation Concepts', 'icon': Icons.lightbulb_outline, 'hasArrow': true},
    {'title': 'User Experience Discussion', 'icon': Icons.person_search_outlined, 'hasArrow': true},
    {'title': 'Software Architecture Planning', 'icon': Icons.desktop_windows_outlined, 'hasArrow': false},
    {'title': 'New Web Design Ideas', 'icon': Icons.language, 'hasArrow': true},
    {'title': 'Customer Feedback Session', 'icon': Icons.forum_outlined, 'hasArrow': true},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F4E9),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // ऊपरी डार्क टील सेक्शन (Top Dark Teal Panel)
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFF0B4A52), Color(0xFF073940)],
                  ),
                  border: Border(
                    bottom: BorderSide(color: Color(0xFFB99B52), width: 2),
                  ),
                ),
                padding: const EdgeInsets.fromLTRB(14, 16, 14, 22),
                child: Column(
                  children: [
                    // सर्च बार (Search Bar)
                    Container(
                      height: 46,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF7F4E9),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xFFD4BC7D), width: 1.8),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.search, color: Color(0xFF5B6668), size: 22),
                          SizedBox(width: 10),
                          Expanded(
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: 'Search all messages',
                                hintStyle: TextStyle(
                                  color: Color(0xFF6B7678),
                                  fontSize: 15,
                                ),
                                border: InputBorder.none,
                                isDense: true,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),

                    // Start Conversation विकल्प
                    _buildTopNavItem(
                      title: 'Start Conversation',
                      icon: Icons.edit_note_rounded,
                      isStartItem: true,
                      trailing: Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: const Color(0xFFF5F2E6).withOpacity(0.55),
                            width: 1.2,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.crop_free,
                          color: Color(0xFFF5F2E6),
                          size: 18,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),

                    // User Hub विकल्प
                    _buildTopNavItem(
                      title: 'User Hub',
                      icon: Icons.manage_accounts_outlined,
                    ),
                    const SizedBox(height: 10),

                    // Loyalty Hub (Active Highlighted) विकल्प
                    _buildTopNavItem(
                      title: 'Loyalty Hub',
                      icon: Icons.diamond_outlined,
                    ),
                    const SizedBox(height: 10),

                    // Inbox विकल्प
                    _buildTopNavItem(
                      title: 'Inbox',
                      icon: Icons.inbox_outlined,
                    ),
                  ],
                ),
              ),

              // निचला क्रीम रंग का लिस्ट सेक्शन (Bottom Topics List)
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 14, 12, 24),
                child: Column(
                  children: topics.map((topic) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Container(
                        padding: const EdgeInsets.fromLTRB(8, 8, 16, 8),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFCFAF2),
                          borderRadius: BorderRadius.circular(50),
                          border: Border.all(color: const Color(0xFFE4DECB)),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF0B4A52).withOpacity(0.06),
                              blurRadius: 5,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 36,
                              height: 36,
                              decoration: const BoxDecoration(
                                color: Color(0xFF0B4A52),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                topic['icon'],
                                color: const Color(0xFFF5F2E6),
                                size: 18,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                topic['title'],
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF1C2B2E),
                                ),
                              ),
                            ),
                            if (topic['hasArrow'])
                              const Icon(
                                Icons.chevron_right,
                                color: Color(0xFF2D3D40),
                                size: 20,
                              ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopNavItem({
    required String title,
    required IconData icon,
    bool isStartItem = false,
    Widget? trailing,
  }) {
    final bool isActive = selectedHub == title;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedHub = title;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFFF6F2E4) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: isActive
              ? Border.all(color: const Color(0xFFC9AB63), width: 1.5)
              : null,
          boxShadow: isActive
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.22),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: isStartItem
                        ? const Color(0xFFF5EED8)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    icon,
                    size: 22,
                    color: isStartItem || isActive
                        ? const Color(0xFF0B4A52)
                        : const Color(0xFFF5F2E6),
                  ),
                ),
                const SizedBox(width: 14),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                    color: isActive
                        ? const Color(0xFF162629)
                        : const Color(0xFFF5F2E6),
                  ),
                ),
              ],
            ),
            if (trailing != null) trailing,
          ],
        ),
      ),
    );
  }
}
