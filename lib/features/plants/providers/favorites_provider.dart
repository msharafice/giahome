import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/plant.dart';

// ما از StateNotifier برای مدیریت منطق لیست علاقه‌مندی‌ها استفاده می‌کنیم
class FavoritesNotifier extends StateNotifier<List<Plant>> {
  FavoritesNotifier() : super([]);

  // اضافه کردن به علاقه‌مندی‌ها
  void toggleFavorite(Plant plant) {
    if (state.contains(plant)) {
      state = state.where((p) => p.id != plant.id).toList();
    } else {
      state = [...state, plant];
    }
  }

  // چک کردن اینکه آیا گیاه در لیست هست یا نه
  bool isFavorite(Plant plant) {
    return state.any((p) => p.id == plant.id);
  }
}

// تعریف پروایدر برای دسترسی در UI
final favoritesProvider = StateNotifierProvider<FavoritesNotifier, List<Plant>>((ref) {
  return FavoritesNotifier();
});
