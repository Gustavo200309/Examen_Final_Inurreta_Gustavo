class City {
  const City({
    required this.name,
    required this.country,
    required this.latitude,
    required this.longitude,
    this.region,
  });

  final String name;
  final String country;
  final String? region;
  final double latitude;
  final double longitude;

  String get fullName {
    final regionPart = (region == null || region!.isEmpty) ? '' : ', $region';
    return '$name$regionPart, $country';
  }

  factory City.fromApiJson(Map<String, dynamic> json) {
    return City(
      name: (json['name'] ?? '').toString(),
      country: (json['country'] ?? '').toString(),
      region: json['admin1']?.toString(),
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );
  }

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      name: (json['name'] ?? '').toString(),
      country: (json['country'] ?? '').toString(),
      region: json['region']?.toString(),
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'country': country,
      'region': region,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    return other is City &&
        other.name == name &&
        other.country == country &&
        other.latitude == latitude &&
        other.longitude == longitude;
  }

  @override
  int get hashCode => Object.hash(name, country, latitude, longitude);
}
