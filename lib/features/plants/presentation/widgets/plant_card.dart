import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/plant.dart';
import '../../providers/theme_provider.dart';
import '../screens/plant_detail_screen.dart';

class PlantCard extends ConsumerWidget {
  final Plant plant;

  const PlantCard({
    super.key,
    required this.plant,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final media = MediaQuery.of(context);
    final w = media.size.width;

    final themeMode = ref.watch(themeProvider);
    final isDarkMode = themeMode == ThemeMode.dark;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        margin: EdgeInsets.only(bottom: w * 0.03),
        padding: EdgeInsets.all(w * 0.03),
        decoration: BoxDecoration(
          color: isDarkMode
              ? const Color(0xFF2D2D2D)
              : Colors.white,
          borderRadius: BorderRadius.circular(w * 0.05),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(w * 0.04),
                    child: Image.asset(
                      plant.image,
                      width: w * 0.22,
                      height: w * 0.22,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) {
                        return Image.asset(
                          'assets/images/plant_placeholder.png',
                          width: w * 0.22,
                          height: w * 0.22,
                          fit: BoxFit.cover,
                        );
                      },
                    ),
                  ),

                  SizedBox(width: w * 0.03),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          plant.nameFa,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: w * 0.042,
                            fontWeight: FontWeight.w700,
                            color: isDarkMode
                                ? Colors.white
                                : const Color(0xFF1B4332),
                          ),
                        ),

                        SizedBox(height: w * 0.01),

                        Text(
                          plant.scientificName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: w * 0.032,
                            color: isDarkMode
                                ? Colors.white70
                                : Colors.black54,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PlantDetailScreen(plant: plant),
                  ),
                );
              },
              style: TextButton.styleFrom(
                foregroundColor: isDarkMode
                    ? const Color(0xFF95D5B2)
                    : const Color(0xFF2E7D32),
                padding: EdgeInsets.symmetric(
                  horizontal: w * 0.02,
                ),
              ),
              child: Text(
                'جزئیات',
                style: TextStyle(
                  fontSize: w * 0.035,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}