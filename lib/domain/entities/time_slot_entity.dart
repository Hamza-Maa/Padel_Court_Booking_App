class TimeSlotEntity {
  final String id;
  final String courtId;
  final DateTime date;
  final String startTime;
  final String endTime;
  final bool isBooked;
  final String? bookedBy;

  TimeSlotEntity({
    required this.id,
    required this.courtId,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.isBooked,
    this.bookedBy,
  });
}
