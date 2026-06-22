import '../models/plant.dart';
import '../sources/plants_local_data_source.dart';

class PlantsRepository {
  final PlantsLocalDataSource _local;

  const PlantsRepository({PlantsLocalDataSource? local})
      : _local = local ?? const PlantsLocalDataSource();

  Future<List<Plant>> getPlants() {
    return _local.getPlants();
  }
}