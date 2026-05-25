class UserModel {
  final String name;
  final double latitude;
  final double longitude;

  const UserModel({
    required this.name,
    required this.latitude,
    required this.longitude,
  });

  Map<String, dynamic> toJson() => {
    'userName': name,
    'lat': latitude,
    'lon': longitude,
  };

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    name: json['userName'] ?? '',
    latitude: (json['lat'] as num).toDouble(),
    longitude: (json['lon'] as num).toDouble(),
  );
}