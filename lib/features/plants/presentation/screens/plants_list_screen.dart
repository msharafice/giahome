import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/plants_provider.dart';
import '../../../../utils/persian_sort.dart';
import '../widgets/plant_card.dart';

class PlantsListScreen extends ConsumerStatefulWidget {
  const PlantsListScreen({super.key});

  @override
  ConsumerState<PlantsListScreen> createState() => _PlantsListScreenState();
}

class _PlantsListScreenState extends ConsumerState<PlantsListScreen> {
  late TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(
      text: ref.read(searchQueryProvider),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final w = media.size.width;
    final h = media.size.height;

    final query = ref.watch(searchQueryProvider);
    final plantsAsync = ref.watch(plantsProvider);

    return Scaffold(
      resizeToAvoidBottomInset: false,

      appBar: PreferredSize(
        preferredSize: Size.fromHeight(h * 0.11),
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
                  color: const Color(0xFFF5E6A9).withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.eco_rounded,
                  color: const Color(0xFFF5E6A9),
                  size: w * 0.06,
                ),
              ),

              SizedBox(width: w * 0.025),

              Text(
                'گیاهوم',
                style: TextStyle(
                  color: const Color(0xFFF5E6A9),
                  fontWeight: FontWeight.bold,
                  fontSize: w * 0.06,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ),
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFE0EEDB), Color(0xFFD0E8C8), Color(0xFFC2DEB8)],
          ),
        ),
        child: plantsAsync.when(
          loading: () => const Center(
            child: CircularProgressIndicator(color: Color(0xFF2D6A4F)),
          ),

          error: (e, st) => _buildError(e, w),

          data: (plants) {
            final sorted = [...plants];
            sorted.sort((a, b) => persianCompare(a.nameFa, b.nameFa));

            final filtered = sorted.where((plant) {
              return query.isEmpty ||
                  plant.nameFa.toLowerCase().contains(query.toLowerCase()) ||
                  plant.scientificName.toLowerCase().contains(
                    query.toLowerCase(),
                  );
            }).toList();

            return Column(
              children: [
                _buildSearchBox(query, w),

                Expanded(
                  child: filtered.isEmpty
                      ? _buildEmptyState(w)
                      : ListView.separated(
                          padding: EdgeInsets.all(w * 0.04),
                          itemCount: filtered.length,
                          separatorBuilder: (_, _) =>
                              SizedBox(height: h * 0.015),
                          itemBuilder: (context, index) =>
                              PlantCard(plant: filtered[index]),
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildSearchBox(String query, double w) {
    return Padding(
      padding: EdgeInsets.all(w * 0.04),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: TextField(
          controller: _searchController,
          textDirection: TextDirection.rtl,
          textAlign: TextAlign.right,
          onChanged: (val) =>
              ref.read(searchQueryProvider.notifier).state = val,
          decoration: InputDecoration(
            hintText: 'جستجو در گیاهان...',
            prefixIcon: const Icon(Icons.search, color: Color(0xFF2D6A4F)),
            suffixIcon: query.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _searchController.clear();
                      ref.read(searchQueryProvider.notifier).state = '';
                    },
                  )
                : null,
            filled: true,
            fillColor: const Color(0xFFF1F6EE),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(double w) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off_rounded,
            size: w * 0.18,
            color: Colors.grey.shade600,
          ),
          SizedBox(height: w * 0.04),
          Text(
            'گیاهی با این مشخصات پیدا نشد',
            style: TextStyle(fontSize: w * 0.042, color: Colors.grey.shade700),
          ),
        ],
      ),
    );
  }

  Widget _buildError(Object e, double w) {
    return Center(
      child: Text(
        'خطا: $e',
        style: TextStyle(color: Colors.red, fontSize: w * 0.04),
      ),
    );
  }
}
