class Plant {
  final String id;
  final String nameFa;
  final String scientificName;
  final String lightNeed;
  final String suitableTempC;
  final String watering;
  final String soilType;
  final String humidityNeed;
  final String fertilizing;
  final String commonProblems;
  final String careTips;
  final String propagation;
  final String image;

  Plant({
    required this.id,
    required this.nameFa,
    required this.scientificName,
    required this.lightNeed,
    required this.suitableTempC,
    required this.watering,
    required this.soilType,
    required this.humidityNeed,
    required this.fertilizing,
    required this.commonProblems,
    required this.careTips,
    required this.propagation,
    required this.image,
  });

  // متد copyWith برای ایجاد نسخه جدید با تغییرات جزئی
  Plant copyWith({
    String? id,
    String? nameFa,
    String? scientificName,
    String? lightNeed,
    String? suitableTempC,
    String? watering,
    String? soilType,
    String? humidityNeed,
    String? fertilizing,
    String? commonProblems,
    String? careTips,
    String? propagation,
    String? image,
  }) {
    return Plant(
      id: id ?? this.id,
      nameFa: nameFa ?? this.nameFa,
      scientificName: scientificName ?? this.scientificName,
      lightNeed: lightNeed ?? this.lightNeed,
      suitableTempC: suitableTempC ?? this.suitableTempC,
      watering: watering ?? this.watering,
      soilType: soilType ?? this.soilType,
      humidityNeed: humidityNeed ?? this.humidityNeed,
      fertilizing: fertilizing ?? this.fertilizing,
      commonProblems: commonProblems ?? this.commonProblems,
      careTips: careTips ?? this.careTips,
      propagation: propagation ?? this.propagation,
      image: image ?? this.image,
    );
  }

  factory Plant.fromJson(Map<String, dynamic> json) {
    return Plant(
      id: json['id'] ?? '',
      nameFa: json['name_fa'] ?? '',
      scientificName: json['scientific_name'] ?? '',
      lightNeed: json['light_need'] ?? '',
      suitableTempC: json['suitable_temp_c'] ?? '',
      watering: json['watering'] ?? '',
      soilType: json['soil_type'] ?? '',
      humidityNeed: json['humidity_need'] ?? '',
      fertilizing: json['fertilizing'] ?? '',
      commonProblems: json['common_problems'] ?? '',
      careTips: json['care_tips'] ?? '',
      propagation: json['propagation'] ?? '',
      image: json['image'] ?? '',
    );
  }
}
