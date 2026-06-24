import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/theme_provider.dart';
import 'favorites_screen.dart';
import 'plants_list_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    PlantsListScreen(),
    FavoritesScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;

    final themeMode = ref.watch(themeProvider);
    final isDarkMode = themeMode == ThemeMode.dark;

    return Scaffold(
      backgroundColor: isDarkMode
          ? const Color(0xFF081C15)
          : const Color(0xFFC2DEB8),

      resizeToAvoidBottomInset: false,
      body: _screens[_selectedIndex],

      bottomNavigationBar: Container(
        margin: EdgeInsets.fromLTRB(w * 0.04, 0, w * 0.04, w * 0.03),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.12),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: NavigationBar(
            backgroundColor: isDarkMode
                ? const Color(0xFF1B4332)
                : const Color(0xFF2D6A4F),

            indicatorColor: isDarkMode
                ? const Color(0xFF95D5B2)
                : const Color(0xFFF5E6A9),

            selectedIndex: _selectedIndex,

            labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,

            onDestinationSelected: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },

            destinations: [
              NavigationDestination(
                icon: Icon(
                  Icons.home_outlined,
                  color: isDarkMode ? Colors.white70 : const Color(0xFF95D5B2),
                ),
                selectedIcon: Icon(
                  Icons.home_rounded,
                  color: isDarkMode
                      ? const Color(0xFF081C15)
                      : const Color(0xFF1B4332),
                ),
                label: 'خانه',
              ),

              NavigationDestination(
                icon: Icon(
                  Icons.favorite_border_rounded,
                  color: isDarkMode ? Colors.white70 : const Color(0xFF95D5B2),
                ),
                selectedIcon: const Icon(
                  Icons.favorite_rounded,
                  color: Colors.red,
                ),
                label: 'علاقه‌مندی‌ها',
              ),

              NavigationDestination(
                icon: Icon(
                  Icons.settings_outlined,
                  color: isDarkMode ? Colors.white70 : const Color(0xFF95D5B2),
                ),
                selectedIcon: Icon(
                  Icons.settings,
                  color: isDarkMode
                      ? const Color(0xFF081C15)
                      : const Color(0xFF1B4332),
                ),
                label: 'تنظیمات',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
