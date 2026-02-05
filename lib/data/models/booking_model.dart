import 'package:rallyup/domain/entities/booking_entity.dart';

class BookingModel extends BookingEntity {
  BookingModel({
    required super.id,
    required super.userId,
    required super.courtId,
    required super.date,
    required super.startTime,
    required super.endTime,
    required super.totalPrice,
    required super.paymentMethod,
    required super.status,
    required super.code,
    required super.createdAt,
    required super.updatedAt,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) => BookingModel(
    id: json['id'] as String,
    userId: json['user_id'] ?? json['userId'] as String,
    courtId: json['court_id'] ?? json['courtId'] as String,
    date: DateTime.parse(json['date'] as String),
    startTime: json['start_time'] ?? json['startTime'] as String,
    endTime: json['end_time'] ?? json['endTime'] as String,
    totalPrice: (json['total_price'] ?? json['totalPrice'] as num).toDouble(),
    paymentMethod: json['payment_method'] ?? json['paymentMethod'] as String,
    status: json['status'] as String,
    code: json['code'] as String,
    createdAt: DateTime.parse(json['created_at'] ?? json['createdAt'] as String),
    updatedAt: DateTime.parse(json['updated_at'] ?? json['updatedAt'] as String),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'user_id': userId,
    'court_id': courtId,
    'date': date.toIso8601String().split('T')[0],
    'start_time': startTime,
    'end_time': endTime,
    'total_price': totalPrice,
    'payment_method': paymentMethod,
    'status': status,
    'code': code,
    'created_at': createdAt.toIso8601String(),
    'updated_at': updatedAt.toIso8601String(),
  };

  BookingModel copyWith({
    String? id,
    String? userId,
    String? courtId,
    DateTime? date,
    String? startTime,
    String? endTime,
    double? totalPrice,
    String? paymentMethod,
    String? status,
    String? code,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => BookingModel(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    courtId: courtId ?? this.courtId,
    date: date ?? this.date,
    startTime: startTime ?? this.startTime,
    endTime: endTime ?? this.endTime,
    totalPrice: totalPrice ?? this.totalPrice,
    paymentMethod: paymentMethod ?? this.paymentMethod,
    status: status ?? this.status,
    code: code ?? this.code,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}
