import 'package:rallyup/domain/entities/booking_entity.dart';
import 'package:rallyup/domain/repositories/booking_repository.dart';
import 'package:rallyup/data/models/booking_model.dart';
import 'package:rallyup/supabase/supabase_config.dart';
import 'package:uuid/uuid.dart';

export 'package:rallyup/domain/repositories/booking_repository.dart' show BookingWithDetails;

class BookingRepositoryImpl implements BookingRepository {
  final _uuid = const Uuid();

  String _generateReservationCode() {
    final uuid = _uuid.v4().replaceAll('-', '').substring(0, 9).toUpperCase();
    return '${uuid.substring(0, 3)}-${uuid.substring(3, 6)}-${uuid.substring(6, 9)}';
  }

  @override
  Future<BookingEntity> createBooking(BookingEntity booking) async {
    final code = _generateReservationCode();
    final newBooking = BookingModel(
      id: '',
      userId: booking.userId,
      courtId: booking.courtId,
      date: booking.date,
      startTime: booking.startTime,
      endTime: booking.endTime,
      totalPrice: booking.totalPrice,
      paymentMethod: booking.paymentMethod,
      status: 'confirmed',
      code: code,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    final result = await SupabaseService.insert(
      'bookings',
      newBooking.toJson()..remove('id'),
    );
    return BookingModel.fromJson(result.first);
  }

  @override
  Future<List<BookingEntity>> getUserBookings(String userId) async {
    final bookings = await SupabaseService.select(
      'bookings',
      filters: {'user_id': userId},
      orderBy: 'date',
      ascending: false,
    );
    return bookings.map((json) => BookingModel.fromJson(json)).toList();
  }

  @override
  Future<List<BookingEntity>> getAllBookings() async {
    final bookings = await SupabaseService.select(
      'bookings',
      orderBy: 'date',
      ascending: false,
    );
    return bookings.map((json) => BookingModel.fromJson(json)).toList();
  }

  @override
  Future<List<BookingWithDetails>> getAllBookingsWithDetails() async {
    final results = await SupabaseConfig.client
        .from('bookings')
        .select('*, courts(name), users(name, surname)')
        .order('date', ascending: false);

    return results.map((json) {
      final booking = BookingModel.fromJson(json);
      final courtName = json['courts']?['name'] ?? 'Unknown Court';
      final userName = json['users']?['name'] ?? 'Unknown';
      final userSurname = json['users']?['surname'] ?? '';
      
      return BookingWithDetails(
        booking: booking,
        courtName: courtName,
        userName: userName,
        userSurname: userSurname,
      );
    }).toList();
  }

  @override
  Future<List<BookingEntity>> getCourtBookings(String courtId, DateTime date) async {
    final dateStr = '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
    dynamic query = SupabaseConfig.client
      .from('bookings')
      .select()
      .eq('court_id', courtId)
      .eq('date', dateStr)
      .neq('status', 'cancelled');
    final List<Map<String, dynamic>> bookings = await query;
    return bookings.map((json) => BookingModel.fromJson(json)).toList();
  }

  @override
  Future<void> cancelBooking(String bookingId) async {
    await SupabaseService.update(
      'bookings',
      {
        'status': 'cancelled',
        'updated_at': DateTime.now().toIso8601String(),
      },
      filters: {'id': bookingId},
    );
  }
}
