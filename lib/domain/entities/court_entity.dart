class CourtEntity {
  final String id;
  final String name;
  final String description;
  final String photoUrl;
  final double pricePerHour;
  final DateTime createdAt;
  final DateTime updatedAt;

  CourtEntity({
    required this.id,
    required this.name,
    required this.description,
    required this.photoUrl,
    required this.pricePerHour,
    required this.createdAt,
    required this.updatedAt,
  });
}
