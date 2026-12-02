import 'package:flutter/material.dart';

import 'exam_home_screen.dart';
import 'rule_list_screen.dart';
import 'search_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final modules = <_ModuleTileData>[
      _ModuleTileData(
        title: 'General',
        khmer: 'ទូទៅ',
        subtitle: 'Driving questions',
        imageAsset: 'assets/icons/icon-general.png',
        moduleKey: 'general',
        color: const Color(0xFF2F80ED),
      ),
      _ModuleTileData(
        title: 'Emergency',
        khmer: 'បន្ទាន់',
        subtitle: 'Urgent situations',
        imageAsset: 'assets/icons/icon-emergency.png',
        moduleKey: 'emergency',
        color: const Color(0xFFFF69B4),
      ),
      _ModuleTileData(
        title: 'Technique',
        khmer: 'បច្ចេកទេស',
        subtitle: 'Driving skills',
        imageAsset: 'assets/icons/icon-technique.png',
        moduleKey: 'technique',
        color: const Color(0xFF4CAF50),
      ),
      _ModuleTileData(
        title: 'Sign',
        khmer: 'សញ្ញា',
        subtitle: 'Traffic signs',
        imageAsset: 'assets/icons/icon-sign.png',
        moduleKey: 'sign',
        color: const Color(0xFFFFA726),
      ),
      _ModuleTileData(
        title: 'Priority',
        khmer: 'អាទេក',
        subtitle: 'Right of way',
        imageAsset: 'assets/icons/icon-priority.png',
        moduleKey: 'priority',
        color: const Color(0xFF845EC2),
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF1565C0),
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        toolbarHeight: 90,
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFFEF9A9A),
                Color(0xFFE57373),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.traffic,
              size: 32,
              color: Colors.white,
            ),
            SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'ការប្រឡងសាកល្បងច្បាប់ចរាចរណ៍',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'Test Driving Rules',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w400,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.info_outline, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'សូមស្វាគមន៍',
                            style: Theme.of(context)
                                .textTheme
                                .headlineMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Welcome',
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'ជ្រើសរើសមេរៀនដើម្បីអនុវត្តច្បាប់ចរាចរណ៍',
                            style: const TextStyle(
                              fontSize: 15,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Choose a module to practice driving rules\nជ្រើសរើសមេរៀនដើម្បីអនុវត្តច្បាប់ចរាចរណ៍',
                            style: const TextStyle(
                              fontSize: 15,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Search box
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                                color: Colors.black12,
                                blurRadius: 10,
                                offset: const Offset(0, 6)),
                          ],
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.search, color: Colors.black45),
                            const SizedBox(width: 8),
                            Expanded(
                              child: TextField(
                                decoration: InputDecoration.collapsed(
                                    hintText:
                                        'Search rules, signs, keywords...'),
                              ),
                            ),
                            IconButton(
                              onPressed: () {},
                              icon: const Icon(Icons.filter_list,
                                  color: Colors.black45),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 18),

                      // Horizontal module row (single row)
                      SizedBox(
                        height: 220,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: modules.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(width: 12),
                          itemBuilder: (context, index) {
                            final module = modules[index];
                            return SizedBox(
                              width: 260,
                              child: _ModernModuleCard(
                                data: module,
                                isFeatured: module.moduleKey == 'sign',
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => SearchScreen(
                                          moduleKey: module.moduleKey,
                                          title: module.title),
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),

              // Rule library button
              Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const RuleListScreen(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.rule),
                  label: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 14),
                    child: Text('View Rules',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600)),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF42A5F5),
                    foregroundColor: Colors.white,
                    minimumSize: const Size.fromHeight(56),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                ),
              ),
              // Start Exam (fixed at bottom)
              Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const ExamHomeScreen()));
                  },
                  icon: const Icon(Icons.play_arrow),
                  label: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 14),
                    child: Text('Start Exam',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600)),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFFF176),
                    foregroundColor: Colors.white,
                    minimumSize: const Size.fromHeight(56),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ModuleTileData {
  final String title;
  final String khmer;
  final String subtitle;
  final String imageAsset;
  final String moduleKey;
  final Color color;

  _ModuleTileData({
    required this.title,
    required this.khmer,
    required this.subtitle,
    required this.imageAsset,
    required this.moduleKey,
    required this.color,
  });
}

class _ModernModuleCard extends StatelessWidget {
  final _ModuleTileData data;
  final bool isFeatured;
  final VoidCallback onTap;

  const _ModernModuleCard(
      {required this.data, this.isFeatured = false, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final iconSize = data.moduleKey == 'priority' ? 40.0 : 48.0;

    return Material(
      color: const Color(0xFFFFF9C4) // Light Yellow
      ,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
                color: data.moduleKey == 'priority'
                    ? data.color
                    : Colors.transparent,
                width: 2),
            boxShadow: [
              BoxShadow(
                  color: Colors.black12,
                  blurRadius: 12,
                  offset: const Offset(0, 6))
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                    color: data.color.withOpacity(0.12),
                    shape: BoxShape.circle),
                child: Center(
                    child: Image.asset(data.imageAsset,
                        width: iconSize,
                        height: iconSize,
                        fit: BoxFit.contain)),
              ),
              const SizedBox(height: 12),
              Text(data.title,
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: data.color)),
              const SizedBox(height: 4),
              Text(data.khmer, style: const TextStyle(color: Colors.black54)),
              const SizedBox(height: 8),
              Expanded(
                  child: Text(data.subtitle,
                      style: const TextStyle(color: Colors.black87),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 3)),
              if (isFeatured)
                Align(
                  alignment: Alignment.bottomRight,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                    decoration: BoxDecoration(
                        color: data.color,
                        borderRadius: BorderRadius.circular(8)),
                    child: const Text('Featured',
                        style: TextStyle(color: Colors.white, fontSize: 12)),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
