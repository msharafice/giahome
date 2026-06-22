import 'package:flutter/material.dart';

import '../../data/models/plant.dart';
import '../screens/plant_detail_screen.dart';

class PlantCard extends StatelessWidget {
  final Plant plant;

  const PlantCard({super.key, required this.plant});

  @override
  Widget build(BuildContext context) {
    // گرفتن ابعاد صفحه
    final media = MediaQuery.of(context);
    final w = media.size.width;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        margin: EdgeInsets.only(bottom: w * 0.03), // فاصله پایین پویا
        padding: EdgeInsets.all(w * 0.03), // پدینگ داخلی پویا
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(w * 0.05),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // بخش تصویر و متن (استفاده از Expanded برای جلوگیری از overflow نام گیاه)
            Expanded(
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(w * 0.04),
                    child: Image.asset(
                      plant.image,
                      width: w * 0.22, // عکس همیشه 22 درصد عرض صفحه
                      height: w * 0.22,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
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

                  // ستون متن‌ها
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          plant.nameFa,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: w * 0.042, // فونت پویا
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: w * 0.01),
                        Text(
                          plant.scientificName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: w * 0.032,
                            color: Colors.black54,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // دکمه جزئیات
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
                foregroundColor: const Color(0xFF2E7D32),
                padding: EdgeInsets.symmetric(horizontal: w * 0.02),
              ),
              child: Text('جزئیات', style: TextStyle(fontSize: w * 0.035)),
            ),
          ],
        ),
      ),
    );
  }
}
