import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/plant.dart';
import '../../providers/favorites_provider.dart';
import '../../providers/theme_provider.dart';

class PlantDetailScreen extends ConsumerWidget {
  final Plant plant;

  const PlantDetailScreen({super.key, required this.plant});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final media = MediaQuery.of(context);
    final w = media.size.width;
    final h = media.size.height;

    final favorites = ref.watch(favoritesProvider);
    final isFav = favorites.any((p) => p.id == plant.id);

    final themeMode = ref.watch(themeProvider);
    final isDarkMode = themeMode == ThemeMode.dark;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: isDarkMode
            ? const Color(0xFF081C15)
            : const Color(0xFFC2DEB8),

        appBar: PreferredSize(
          preferredSize: Size.fromHeight(h * 0.11),
          child: AppBar(
            elevation: 8,
            centerTitle: true,
            backgroundColor: const Color(0xFF2D6A4F),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(w * 0.08),
              ),
            ),
            title: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.eco_rounded,
                  color: const Color(0xFFF5E6A9),
                  size: w * 0.06,
                ),
                SizedBox(width: w * 0.02),
                Flexible(
                  child: Text(
                    plant.nameFa,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: const Color(0xFFF5E6A9),
                      fontWeight: FontWeight.bold,
                      fontSize: w * 0.05,
                    ),
                  ),
                ),
              ],
            ),
            actions: [
              Padding(
                padding: EdgeInsets.only(left: w * 0.02),
                child: Container(
                  margin: EdgeInsets.symmetric(vertical: w * 0.02),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: IconButton(
                    iconSize: w * 0.065,
                    icon: Icon(
                      isFav
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      color: isFav ? Colors.red.shade300 : Colors.white,
                    ),
                    onPressed: () {
                      ref
                          .read(favoritesProvider.notifier)
                          .toggleFavorite(plant);
                    },
                  ),
                ),
              ),
            ],
          ),
        ),

        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: isDarkMode
                  ? [const Color(0xFF1B4332), const Color(0xFF081C15)]
                  : [
                      const Color(0xFFE0EEDB),
                      const Color(0xFFD0E8C8),
                      const Color(0xFFC2DEB8),
                    ],
            ),
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  margin: EdgeInsets.all(w * 0.04),
                  decoration: BoxDecoration(
                    color: isDarkMode
                        ? const Color(0xFF2D2D2D)
                        : const Color(0xFFF1F6EE),
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.12),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(28),
                    child: AspectRatio(
                      aspectRatio: 1.2,
                      child: Image.asset(
                        plant.image,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) {
                          return Image.asset(
                            'assets/images/plant_placeholder.png',
                            fit: BoxFit.cover,
                          );
                        },
                      ),
                    ),
                  ),
                ),

                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: w * 0.04,
                    vertical: h * 0.01,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        plant.nameFa,
                        style: TextStyle(
                          fontSize: w * 0.06,
                          fontWeight: FontWeight.bold,
                          color: isDarkMode
                              ? Colors.white
                              : const Color(0xFF1B4332),
                        ),
                      ),

                      SizedBox(height: h * 0.005),

                      Text(
                        plant.scientificName,
                        style: TextStyle(
                          fontSize: w * 0.04,
                          color: isDarkMode ? Colors.white70 : Colors.black54,
                          fontStyle: FontStyle.italic,
                        ),
                      ),

                      SizedBox(height: h * 0.03),

                      _buildSectionTitle("نکات مراقبت", w, isDarkMode),

                      Text(
                        plant.careTips,
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          fontSize: w * 0.038,
                          height: 1.7,
                          color: isDarkMode ? Colors.white : Colors.black87,
                        ),
                      ),

                      SizedBox(height: h * 0.03),

                      _buildSectionTitle("شرایط نگهداری", w, isDarkMode),

                      SizedBox(height: h * 0.015),

                      _InfoTile(
                        icon: Icons.wb_sunny_outlined,
                        title: "نور",
                        value: plant.lightNeed,
                        w: w,
                        isDarkMode: isDarkMode,
                      ),

                      _InfoTile(
                        icon: Icons.thermostat_outlined,
                        title: "دما",
                        value: "${plant.suitableTempC} °C",
                        w: w,
                        isDarkMode: isDarkMode,
                      ),

                      _InfoTile(
                        icon: Icons.water_drop_outlined,
                        title: "آبیاری",
                        value: plant.watering,
                        w: w,
                        isDarkMode: isDarkMode,
                      ),

                      _InfoTile(
                        icon: Icons.grass,
                        title: "خاک",
                        value: plant.soilType,
                        w: w,
                        isDarkMode: isDarkMode,
                      ),
                      _InfoTile(
                        icon: Icons.opacity,
                        title: "رطوبت",
                        value: plant.humidityNeed,
                        w: w,
                        isDarkMode: isDarkMode,
                      ),

                      _InfoTile(
                        icon: Icons.local_florist_outlined,
                        title: "کوددهی",
                        value: plant.fertilizing,
                        w: w,
                        isDarkMode: isDarkMode,
                      ),

                      SizedBox(height: h * 0.03),

                      _buildSectionTitle("مشکلات رایج", w, isDarkMode),

                      Text(
                        plant.commonProblems,
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          fontSize: w * 0.038,
                          height: 1.7,
                          color: isDarkMode ? Colors.white : Colors.black87,
                        ),
                      ),

                      SizedBox(height: h * 0.03),

                      _buildSectionTitle("تکثیر", w, isDarkMode),

                      Text(
                        plant.propagation,
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          fontSize: w * 0.038,
                          height: 1.7,
                          color: isDarkMode ? Colors.white : Colors.black87,
                        ),
                      ),

                      SizedBox(height: h * 0.05),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, double w, bool isDarkMode) {
    return Padding(
      padding: EdgeInsets.only(bottom: w * 0.03),
      child: Row(
        children: [
          Container(
            width: 5,
            height: w * 0.07,
            decoration: BoxDecoration(
              color: const Color(0xFF2D6A4F),
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          SizedBox(width: w * 0.02),
          Text(
            title,
            style: TextStyle(
              color: isDarkMode ? Colors.white : const Color(0xFF1B4332),
              fontSize: w * 0.048,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final double w;
  final bool isDarkMode;

  const _InfoTile({
    required this.icon,
    required this.title,
    required this.value,
    required this.w,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: w * 0.03),
      padding: EdgeInsets.all(w * 0.035),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF2D2D2D) : const Color(0xFFF1F6EE),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        textDirection: TextDirection.rtl,
        children: [
          Container(
            padding: EdgeInsets.all(w * 0.02),
            decoration: BoxDecoration(
              color: isDarkMode
                  ? const Color(0xFF1B4332)
                  : const Color(0xFFDCECD7),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: const Color(0xFF95D5B2), size: w * 0.06),
          ),

          SizedBox(width: w * 0.03),

          Expanded(
            child: RichText(
              textAlign: TextAlign.right,
              text: TextSpan(
                style: TextStyle(
                  fontSize: w * 0.038,
                  color: isDarkMode ? Colors.white : Colors.black87,
                ),
                children: [
                  TextSpan(
                    text: "$title: ",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: isDarkMode
                          ? const Color(0xFF95D5B2)
                          : const Color(0xFF1B4332),
                    ),
                  ),
                  TextSpan(text: value),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
