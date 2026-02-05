class PointTransactionEntity {
  final String id;
  final String userId;
  final double amount;
  final String transactionType;
  final String? relatedBookingId;
  final String? adminId;
  final DateTime createdAt;

  PointTransactionEntity({
    required this.id,
    required this.userId,
    required this.amount,
    required this.transactionType,
    this.relatedBookingId,
    this.adminId,
    required this.createdAt,
  });
}
