import 'dart:convert';
import 'dart:developer' as dev; // برای ثبت لاگ‌های سیستمی و دیباگ حرفه‌ای
import 'package:flutter/services.dart' show rootBundle;

import '../models/plant.dart';

class PlantsLocalDataSource {
  const PlantsLocalDataSource();

  /// متد بارگذاری لیست گیاهان از فایل JSON محلی
  Future<List<Plant>> getPlants() async {
    try {
      // ۱. تلاش برای خواندن رشته خام از فایل assets
      // نکته: مطمئن شو مسیر فایل در pubspec.yaml تعریف شده باشد
      final raw = await rootBundle.loadString('assets/data/plants_fa.json');

      // ۲. تبدیل رشته (String) به ساختار داده‌ای قابل فهم برای دارت (List/Map)
      final List<dynamic> data = jsonDecode(raw);

      // ۳. تبدیل تک‌تک آیتم‌های لیست به شیء Plant با استفاده از متد fromJson
      // استفاده از as Map<String, dynamic> برای جلوگیری از خطاهای تایپینگ در زمان اجرا
      return data.map((e) => Plant.fromJson(e as Map<String, dynamic>)).toList();

    } catch (e, stackTrace) {
      // در صورت بروز هرگونه خطا (مثل نبودن فایل یا فرمت غلط JSON)
      // خطا را با جزئیات کامل لاگ می‌کنیم
      dev.log(
        'Error occurred while fetching plants from assets',
        error: e,
        stackTrace: stackTrace,
        name: 'PlantsLocalDataSource',
      );

      // در این لایه بهتر است یک لیست خالی برگردانیم تا لایه‌های بالاتر (UI) دچار کرش نشوند
      // اما لاگ بالا به ما می‌گوید که چرا لیست خالی است.
      return [];
    }
  }
}
