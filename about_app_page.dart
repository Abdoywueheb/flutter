import 'package:flutter/material.dart';

class AboutAppPage extends StatelessWidget {
  const AboutAppPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
          color: Colors.black87,
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'About App',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500, color: Colors.black87),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(0.5),
          child: Container(color: const Color(0xFFE0E0E0), height: 0.5),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // App badge row
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE0E0E0), width: 0.5),
            ),
            child: Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: const Color(0xFF185FA5),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(Icons.bolt_rounded, color: Colors.white, size: 28),
                ),
                const SizedBox(width: 14),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('YourApp', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                    SizedBox(height: 3),
                    Text('Version 2.4.1 · Build 2025050801', style: TextStyle(fontSize: 12, color: Color(0xFF888888))),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // App Info section
          const Text('APP INFO', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: Color(0xFF888888), letterSpacing: 0.8)),
          const SizedBox(height: 10),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE0E0E0), width: 0.5),
            ),
            child: Column(
              children: [
                _infoRow('Version', '2.4.1', showDivider: true),
                _infoRow('Released', 'May 2025', showDivider: true),
                _infoRow('Developer', 'Your Company', showDivider: true),
                _infoRow('Platform', 'iOS & Android', showDivider: false),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // About section
          const Text('ABOUT', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: Color(0xFF888888), letterSpacing: 0.8)),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE0E0E0), width: 0.5),
            ),
            child: const Text(
              'YourApp is built to make your daily life easier. We\'re constantly improving the experience based on your feedback.',
              style: TextStyle(fontSize: 13, color: Color(0xFF666666), height: 1.7),
            ),
          ),
          const SizedBox(height: 20),

          // Action buttons
          Row(
            children: [
              _actionBtn(Icons.star_outline_rounded, 'Rate Us', const Color(0xFFFAEEDA), const Color(0xFF854F0B)),
              const SizedBox(width: 8),
              _actionBtn(Icons.share_outlined, 'Share App', const Color(0xFFE6F1FB), const Color(0xFF185FA5)),
              const SizedBox(width: 8),
              _actionBtn(Icons.system_update_outlined, 'Update', const Color(0xFFEAF3DE), const Color(0xFF3B6D11)),
            ],
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value, {required bool showDivider}) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(fontSize: 13, color: Color(0xFF888888))),
              Text(value, style: const TextStyle(fontSize: 13, color: Colors.black87)),
            ],
          ),
        ),
        if (showDivider) const Divider(height: 0.5, thickness: 0.5, color: Color(0xFFE0E0E0)),
      ],
    );
  }

  Widget _actionBtn(IconData icon, String label, Color bg, Color iconColor) {
    return Expanded(
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFE0E0E0), width: 0.5),
          ),
          child: Column(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(8)),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              const SizedBox(height: 6),
              Text(label, style: const TextStyle(fontSize: 12, color: Color(0xFF666666))),
            ],
          ),
        ),
      ),
    );
  }
}
