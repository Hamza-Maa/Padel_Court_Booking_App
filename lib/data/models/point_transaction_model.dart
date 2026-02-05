import 'package:rallyup/domain/entities/point_transaction_entity.dart';

class PointTransactionModel extends PointTransactionEntity {
  PointTransactionModel({
    required super.id,
    required super.userId,
    required super.amount,
    required super.transactionType,
    super.relatedBookingId,
    super.adminId,
    required super.createdAt,
  });

  factory PointTransactionModel.fromJson(Map<String, dynamic> json) => PointTransactionModel(
    id: json['id'] as String,
    userId: json['user_id'] ?? json['userId'] as String,
    amount: (json['amount'] as num).toDouble(),
    transactionType: json['transaction_type'] ?? json['transactionType'] as String,
    relatedBookingId: json['related_booking_id'] ?? json['relatedBookingId'] as String?,
    adminId: json['admin_id'] ?? json['adminId'] as String?,
    createdAt: DateTime.parse(json['created_at'] ?? json['createdAt'] as String),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'user_id': userId,
    'amount': amount,
    'transaction_type': transactionType,
    'related_booking_id': relatedBookingId,
    'admin_id': adminId,
    'created_at': createdAt.toIso8601String(),
  };

  PointTransactionModel copyWith({
    String? id,
    String? userId,
    double? amount,
    String? transactionType,
    String? relatedBookingId,
    String? adminId,
    DateTime? createdAt,
  }) => PointTransactionModel(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    amount: amount ?? this.amount,
    transactionType: transactionType ?? this.transactionType,
    relatedBookingId: relatedBookingId ?? this.relatedBookingId,
    adminId: adminId ?? this.adminId,
    createdAt: createdAt ?? this.createdAt,
  );
}
