import 'package:rallyup/domain/entities/booking_entity.dart';

class BookingWithDetails {
  final BookingEntity booking;
  final String courtName;
  final String userName;
  final String userSurname;

  BookingWithDetails({
    required this.booking,
    required this.courtName,
    required this.userName,
    required this.userSurname,
  });
}

abstract class BookingRepository {
  Future<BookingEntity> createBooking(BookingEntity booking);
  Future<List<BookingEntity>> getUserBookings(String userId);
  Future<List<BookingEntity>> getAllBookings();
  Future<List<BookingWithDetails>> getAllBookingsWithDetails();
  Future<List<BookingEntity>> getCourtBookings(String courtId, DateTime date);
  Future<void> cancelBooking(String bookingId);
}
