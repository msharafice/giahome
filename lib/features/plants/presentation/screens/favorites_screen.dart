import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/favorites_provider.dart';
import '../../providers/theme_provider.dart';
import '../widgets/plant_card.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final media = MediaQuery.of(context);
    final w = media.size.width;

    final favoritePlants = ref.watch(favoritesProvider);
    final themeMode = ref.watch(themeProvider);
    final isDarkMode = themeMode == ThemeMode.dark;

    return Scaffold(
      backgroundColor: isDarkMode
          ? const Color(0xFF081C15)
          : const Color(0xFFC2DEB8),
      resizeToAvoidBottomInset: false,

      appBar: PreferredSize(
        preferredSize: Size.fromHeight(w * 0.18),
        child: AppBar(
          centerTitle: true,
          elevation: 10,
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
              Icon(
                Icons.favorite_rounded,
                color: Colors.red.shade300,
                size: w * 0.07,
              ),
              SizedBox(width: w * 0.02),
              Text(
                'علاقه‌مندی‌ها',
                style: TextStyle(
                  fontSize: w * 0.055,
                  color: const Color(0xFFF5E6A9),
                  fontWeight: FontWeight.bold,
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

        child: favoritePlants.isEmpty
            ? _buildEmptyState(w, isDarkMode)
            : ListView.separated(
                padding: EdgeInsets.all(w * 0.04),
                itemCount: favoritePlants.length,
                separatorBuilder: (_, __) => SizedBox(height: w * 0.03),
                itemBuilder: (context, index) {
                  final plant = favoritePlants[index];

                  return Stack(
                    children: [
                      PlantCard(plant: plant),

                      Positioned(
                        top: w * 0.015,
                        left: w * 0.015,
                        child: Container(
                          decoration: BoxDecoration(
                            color: isDarkMode
                                ? const Color(0xFF2D2D2D)
                                : Colors.white.withValues(alpha: 0.85),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.08),
                                blurRadius: 6,
                              ),
                            ],
                          ),
                          child: IconButton(
                            iconSize: w * 0.06,
                            icon: const Icon(
                              Icons.favorite_rounded,
                              color: Colors.red,
                            ),
                            tooltip: 'حذف از علاقه‌مندی‌ها',
                            onPressed: () {
                              ref
                                  .read(favoritesProvider.notifier)
                                  .toggleFavorite(plant);
                            },
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
      ),
    );
  }

  Widget _buildEmptyState(double w, bool isDarkMode) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: w * 0.08),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: w * 0.3,
              height: w * 0.3,
              decoration: BoxDecoration(
                color: isDarkMode
                    ? const Color(0xFF2D2D2D)
                    : const Color(0xFFF1F6EE),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 12,
                  ),
                ],
              ),
              child: Icon(
                Icons.favorite_border_rounded,
                size: w * 0.15,
                color: const Color(0xFF95D5B2),
              ),
            ),

            SizedBox(height: w * 0.05),

            Text(
              'هنوز گیاهی به علاقه‌مندی‌ها اضافه نکرده‌اید',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: w * 0.045,
                fontWeight: FontWeight.w600,
                color: isDarkMode ? Colors.white : const Color(0xFF1B4332),
              ),
            ),

            SizedBox(height: w * 0.02),

            Text(
              'گیاه‌های مورد علاقه‌تان را ذخیره کنید 🌿',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: w * 0.037,
                color: isDarkMode ? Colors.white70 : Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
