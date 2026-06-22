import 'package:flutter/material.dart';
import 'favorites_screen.dart';
import 'plants_list_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [PlantsListScreen(), FavoritesScreen()];

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFC2DEB8), // ← این خط مهمه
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
            backgroundColor: const Color(0xFF2D6A4F),
            indicatorColor: const Color(0xFFF5E6A9),
            selectedIndex: _selectedIndex,
            labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,

            onDestinationSelected: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },

            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined, color: Color(0xFF95D5B2)),
                selectedIcon: Icon(
                  Icons.home_rounded,
                  color: Color(0xFF1B4332),
                ),
                label: 'خانه',
              ),
              NavigationDestination(
                icon: Icon(
                  Icons.favorite_border_rounded,
                  color: Color(0xFF95D5B2),
                ),
                selectedIcon: Icon(Icons.favorite_rounded, color: Colors.red),
                label: 'علاقه‌مندی‌ها',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
