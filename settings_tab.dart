import 'package:flutter/material.dart';

import 'help_centre_page.dart';
import 'contact_us_page.dart';
import 'about_app_page.dart';
import 'privacy_policy_page.dart';
import 'terms_conditions_page.dart';
import 'change_password_page.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool darkMode = false;
  bool notifications = true;
  String currentLanguage = "العربية";

  // دالة تغيير اللغة
  void _changeLanguage(String lang) {
    setState(() {
      currentLanguage = lang;
    });

    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          lang == "العربية"
              ? "تم تغيير اللغة إلى العربية"
              : "Language changed to English",
        ),
        backgroundColor: const Color(0xFF00B4D8),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = darkMode;

    final bgColor =
        isDark ? const Color(0xFF0F172A) : const Color(0xFFF8FAFF);

    final cardColor =
        isDark ? const Color(0xFF1E2937) : Colors.white;

    final textColor =
        isDark ? Colors.white : Colors.black87;

    final subtitleColor =
        isDark ? Colors.grey[400] : Colors.grey;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: cardColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios,
            color: textColor,
            size: 26,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Settings",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // التفضيلات
            Text(
              "التفضيلات",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: subtitleColor,
              ),
            ),

            const SizedBox(height: 12),

            _buildSettingsCard(
              cardColor,
              [

                // اللغة
                _buildSettingsItem(
                  icon: Icons.language,
                  color: const Color(0xFFBAE6FD),
                  title: "Language",
                  subtitle: "لغة التطبيق",

                  trailing: Text(
                    currentLanguage,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: textColor,
                    ),
                  ),

                  showDivider: true,
                  isDark: isDark,

                  onTap: () => _showLanguageBottomSheet(),
                ),

                // الوضع الليلي
                _buildSettingsItem(
                  icon: Icons.dark_mode_outlined,
                  color: const Color(0xFFFEF3C7),
                  title: "Dark mode",
                  subtitle: "الوضع الليلي",

                  trailing: Switch(
                    value: darkMode,
                    onChanged: (val) {
                      setState(() {
                        darkMode = val;
                      });
                    },
                    activeColor: const Color(0xFF00B4D8),
                  ),

                  showDivider: true,
                  isDark: isDark,
                ),

                // الإشعارات
                _buildSettingsItem(
                  icon: Icons.notifications_outlined,
                  color: const Color(0xFFBAE6FD),
                  title: "Notifications",
                  subtitle: "الإشعارات",

                  trailing: Switch(
                    value: notifications,
                    onChanged: (val) {
                      setState(() {
                        notifications = val;
                      });
                    },
                    activeColor: const Color(0xFF00B4D8),
                  ),

                  showDivider: false,
                  isDark: isDark,
                ),
              ],
            ),

            const SizedBox(height: 24),

            // الحساب
            Text(
              "الحساب",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: subtitleColor,
              ),
            ),

            const SizedBox(height: 12),

            _buildSettingsCard(
              cardColor,
              [
                _buildSettingsItem(
                  icon: Icons.lock_outline,
                  color: const Color(0xFFBAE6FD),
                  title: "Change password",
                  subtitle: "تغيير كلمة المرور",
                  showDivider: false,
                  isDark: isDark,

                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ChangePasswordPage(),
                      ),
                    );
                  },
                ),
              ],
            ),

            const SizedBox(height: 24),

            // المساعدة والدعم
            Text(
              "المساعدة والدعم",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: subtitleColor,
              ),
            ),

            const SizedBox(height: 12),

            _buildSettingsCard(
              cardColor,
              [

                // Help Center
                _buildSettingsItem(
                  icon: Icons.help_outline,
                  color: const Color(0xFFBBF7D0),
                  title: "Help centre",
                  subtitle: "مركز المساعدة",
                  showDivider: true,
                  isDark: isDark,

                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const HelpCentrePage(),
                      ),
                    );
                  },
                ),

                // Contact Us
                _buildSettingsItem(
                  icon: Icons.contact_support_outlined,
                  color: const Color(0xFFBAE6FD),
                  title: "Contact us",
                  subtitle: "تواصل معنا",
                  showDivider: false,
                  isDark: isDark,

                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ContactUsPage(),
                      ),
                    );
                  },
                ),
              ],
            ),

            const SizedBox(height: 24),

            // قانوني ومعلومات
            Text(
              "قانوني ومعلومات",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: subtitleColor,
              ),
            ),

            const SizedBox(height: 12),

            _buildSettingsCard(
              cardColor,
              [

                // About App
                _buildSettingsItem(
                  icon: Icons.info_outline,
                  color: const Color(0xFFE0E7FF),
                  title: "About app",
                  subtitle: "التطبيق عن • v2.4.1",
                  showDivider: true,
                  isDark: isDark,

                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AboutAppPage(),
                      ),
                    );
                  },
                ),

                // Privacy Policy
                _buildSettingsItem(
                  icon: Icons.privacy_tip_outlined,
                  color: const Color(0xFFE0E7FF),
                  title: "Privacy policy",
                  subtitle: "سياسة الخصوصية",
                  showDivider: true,
                  isDark: isDark,

                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const PrivacyPolicyPage(),
                      ),
                    );
                  },
                ),

                // Terms & Conditions
                _buildSettingsItem(
                  icon: Icons.description_outlined,
                  color: const Color(0xFFE0E7FF),
                  title: "Terms & conditions",
                  subtitle: "الشروط والأحكام",
                  showDivider: false,
                  isDark: isDark,

                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const TermsConditionsPage(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsCard(
    Color cardColor,
    List<Widget> children,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        children: children,
      ),
    );
  }

  Widget _buildSettingsItem({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    Widget? trailing,
    required bool showDivider,
    required bool isDark,
    VoidCallback? onTap,
  }) {
    return Column(
      children: [

        ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),

          leading: Container(
            width: 42,
            height: 42,

            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(10),
            ),

            child: Icon(
              icon,
              color: Colors.black87,
              size: 24,
            ),
          ),

          title: Text(
            title,
            style: TextStyle(
              fontSize: 16.5,
              fontWeight: FontWeight.w500,
              color: isDark
                  ? Colors.white
                  : Colors.black87,
            ),
          ),

          subtitle: Text(
            subtitle,
            style: TextStyle(
              fontSize: 13.5,
              color: isDark
                  ? Colors.grey[400]
                  : Colors.grey,
            ),
          ),

          trailing: trailing,
          onTap: onTap,
        ),

        if (showDivider)
          Divider(
            height: 1,
            thickness: 1,
            indent: 74,
            endIndent: 16,
            color: isDark
                ? Colors.grey[800]
                : Colors.grey[200],
          ),
      ],
    );
  }

  void _showLanguageBottomSheet() {
    showModalBottomSheet(
      context: context,

      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),

      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              const Text(
                "اختر اللغة",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              ListTile(
                title: const Text("العربية"),

                trailing: currentLanguage == "العربية"
                    ? const Icon(
                        Icons.check,
                        color: Color(0xFF00B4D8),
                      )
                    : null,

                onTap: () => _changeLanguage("العربية"),
              ),

              ListTile(
                title: const Text("English"),

                trailing: currentLanguage == "English"
                    ? const Icon(
                        Icons.check,
                        color: Color(0xFF00B4D8),
                      )
                    : null,

                onTap: () => _changeLanguage("English"),
              ),
            ],
          ),
        );
      },
    );
  }
}