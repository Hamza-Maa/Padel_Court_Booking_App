class BookingEntity {
  final String id;
  final String userId;
  final String courtId;
  final DateTime date;
  final String startTime;
  final String endTime;
  final double totalPrice;
  final String paymentMethod;
  final String status;
  final String code;
  final DateTime createdAt;
  final DateTime updatedAt;

  BookingEntity({
    required this.id,
    required this.userId,
    required this.courtId,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.totalPrice,
    required this.paymentMethod,
    required this.status,
    required this.code,
    required this.createdAt,
    required this.updatedAt,
  });
}
