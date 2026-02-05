import 'package:rallyup/domain/entities/court_entity.dart';
import 'package:rallyup/supabase/supabase_config.dart';

class CourtModel extends CourtEntity {
  CourtModel({
    required super.id,
    required super.name,
    required super.description,
    required super.photoUrl,
    required super.pricePerHour,
    required super.createdAt,
    required super.updatedAt,
  });

  factory CourtModel.fromJson(Map<String, dynamic> json) {
    // Get the photo path from database
    final photoPath = json['photo_url'] ?? json['photoUrl'] as String;
    
    // Convert to full Supabase storage URL (handles both filenames and full URLs)
    final fullPhotoUrl = SupabaseService.getStorageUrl(photoPath);
    
    return CourtModel(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      photoUrl: fullPhotoUrl,
      pricePerHour: (json['price_per_hour'] ?? json['pricePerHour'] as num).toDouble(),
      createdAt: DateTime.parse(json['created_at'] ?? json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updated_at'] ?? json['updatedAt'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'description': description,
    'photo_url': photoUrl,
    'price_per_hour': pricePerHour,
    'created_at': createdAt.toIso8601String(),
    'updated_at': updatedAt.toIso8601String(),
  };

  CourtModel copyWith({
    String? id,
    String? name,
    String? description,
    String? photoUrl,
    double? pricePerHour,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => CourtModel(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description ?? this.description,
    photoUrl: photoUrl ?? this.photoUrl,
    pricePerHour: pricePerHour ?? this.pricePerHour,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}
