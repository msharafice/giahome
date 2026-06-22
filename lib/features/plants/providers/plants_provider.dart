import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:giahome/utils/persian_sort.dart';


import '../data/models/plant.dart';
import '../data/repositories/plants_repository.dart';

final plantsRepositoryProvider = Provider<PlantsRepository>((ref) {
  return const PlantsRepository();
});

final plantsProvider = FutureProvider<List<Plant>>((ref) async {
  final repo = ref.watch(plantsRepositoryProvider);
  return repo.getPlants();
});

final searchQueryProvider = StateProvider<String>((ref) => '');

// این کلاس لیست گیاهان را از ریپازیتوری می‌گیرد و مرتب می‌کند
class SortedPlantsNotifier extends StateNotifier<AsyncValue<List<Plant>>> {
  final PlantsRepository repository;

  SortedPlantsNotifier(this.repository) : super(const AsyncValue.loading()) {
    _fetchAndSort();
  }

  Future<void> _fetchAndSort() async {
    state = const AsyncValue.loading();
    try {
      final plants = await repository.getPlants();
      // مرتب‌سازی با تابع فارسی
      plants.sort((a, b) => persianCompare(a.nameFa, b.nameFa));
      state = AsyncValue.data(plants);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }
}

// جایگزین کردن FutureProvider با این نسخه
final sortedPlantsProvider = StateNotifierProvider<SortedPlantsNotifier, AsyncValue<List<Plant>>>((ref) {
  return SortedPlantsNotifier(ref.watch(plantsRepositoryProvider));
});
