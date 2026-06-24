import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../providers/theme_provider.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  String appVersion = '';

  @override
  void initState() {
    super.initState();
    _loadVersion();
  }

  Future<void> _loadVersion() async {
    final info = await PackageInfo.fromPlatform();

    if (mounted) {
      setState(() {
        appVersion = info.version;
      });
    }
  }

  Future<void> _sendEmail() async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: 'gahoom.app@gmail.com',
      queryParameters: {'subject': 'ارتباط با گیاهوم'},
    );

    try {
      if (await canLaunchUrl(emailUri)) {
        await launchUrl(emailUri, mode: LaunchMode.externalApplication);
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('برنامه ایمیل یافت نشد')),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('خطا در باز کردن ایمیل: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;

    final themeMode = ref.watch(themeProvider);
    final isDarkMode = themeMode == ThemeMode.dark;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(w * 0.18),
        child: AppBar(
          elevation: 8,
          centerTitle: true,
          backgroundColor: const Color(0xFF2D6A4F),
          shadowColor: Colors.black26,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              bottom: Radius.circular(w * 0.08),
            ),
          ),
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(w * 0.015),
                decoration: BoxDecoration(
                  color: const Color(0xFFF5E6A9).withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.settings_rounded,
                  color: const Color(0xFFF5E6A9),
                  size: w * 0.06,
                ),
              ),
              SizedBox(width: w * 0.025),
              Text(
                "تنظیمات",
                style: TextStyle(
                  color: const Color(0xFFF5E6A9),
                  fontWeight: FontWeight.bold,
                  fontSize: w * 0.055,
                ),
              ),
            ],
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDarkMode
                ? const [Color(0xFF1B4332), Color(0xFF081C15)]
                : const [
                    Color(0xFFE0EEDB),
                    Color(0xFFD0E8C8),
                    Color(0xFFC2DEB8),
                  ],
          ),
        ),
        child: ListView(
          padding: EdgeInsets.all(w * 0.04),
          children: [
            _buildCard(
              isDarkMode,
              SwitchListTile(
                value: isDarkMode,
                activeColor: const Color(0xFF2D6A4F),
                secondary: Icon(
                  Icons.dark_mode_rounded,
                  color: isDarkMode
                      ? const Color(0xFF95D5B2)
                      : const Color(0xFF2D6A4F),
                ),
                title: Text(
                  "حالت تاریک",
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    color: isDarkMode ? Colors.white : Colors.black87,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                onChanged: (value) {
                  ref.read(themeProvider.notifier).toggleTheme(value);
                },
              ),
            ),

            SizedBox(height: w * 0.03),

            _buildCard(
              isDarkMode,
              ListTile(
                leading: Icon(
                  Icons.eco_rounded,
                  color: isDarkMode
                      ? const Color(0xFF95D5B2)
                      : const Color(0xFF2D6A4F),
                ),
                title: Text(
                  "درباره گیاهوم",
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    color: isDarkMode ? Colors.white : Colors.black87,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  "مرجع نگهداری و مراقبت از گیاهان آپارتمانی",
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    color: isDarkMode ? Colors.white70 : Colors.black54,
                  ),
                ),
              ),
            ),

            SizedBox(height: w * 0.03),

            _buildCard(
              isDarkMode,
              ListTile(
                onTap: _sendEmail,
                leading: Icon(
                  Icons.mail_outline_rounded,
                  color: isDarkMode
                      ? const Color(0xFF95D5B2)
                      : const Color(0xFF2D6A4F),
                ),
                title: Text(
                  "ارتباط با ما",
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    color: isDarkMode ? Colors.white : Colors.black87,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  "mmgreenstudio83@gmail.com",
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    color: isDarkMode ? Colors.white70 : Colors.black54,
                  ),
                ),
                trailing: Icon(
                  Icons.arrow_forward_ios,
                  size: 18,
                  color: isDarkMode ? Colors.white70 : Colors.black54,
                ),
              ),
            ),

            SizedBox(height: w * 0.03),

            _buildCard(
              isDarkMode,
              ListTile(
                leading: Icon(
                  Icons.info_outline_rounded,
                  color: isDarkMode
                      ? const Color(0xFF95D5B2)
                      : const Color(0xFF2D6A4F),
                ),
                title: Text(
                  "نسخه برنامه",
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    color: isDarkMode ? Colors.white : Colors.black87,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  appVersion,
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    color: isDarkMode ? Colors.white70 : Colors.black54,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(bool isDarkMode, Widget child) {
    return Material(
      color: isDarkMode ? const Color(0xFF2D2D2D) : const Color(0xFFF1F6EE),
      elevation: 4,
      shadowColor: Colors.black12,
      borderRadius: BorderRadius.circular(20),
      child: ClipRRect(borderRadius: BorderRadius.circular(20), child: child),
    );
  }
}
