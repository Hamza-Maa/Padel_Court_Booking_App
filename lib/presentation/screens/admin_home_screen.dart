import 'package:flutter/material.dart';
import 'package:rallyup/data/repositories/user_repository_impl.dart';
import 'package:rallyup/data/repositories/booking_repository_impl.dart';
import 'package:rallyup/data/repositories/court_repository_impl.dart';
import 'package:rallyup/domain/entities/user_entity.dart';
import 'package:rallyup/domain/entities/booking_entity.dart';
import 'package:rallyup/domain/entities/court_entity.dart';
import 'package:rallyup/data/models/court_model.dart';
import 'package:rallyup/data/models/user_model.dart';
import 'package:rallyup/presentation/screens/booking_details_screen.dart';
import 'package:intl/intl.dart';

class _BookingWithDetails {
  final BookingEntity booking;
  final CourtEntity court;
  final UserEntity user;

  _BookingWithDetails({
    required this.booking,
    required this.court,
    required this.user,
  });
}

class AdminHomeScreen extends StatefulWidget {
  const AdminHomeScreen({super.key});

  @override
  State<AdminHomeScreen> createState() => _AdminHomeScreenState();
}

class _AdminHomeScreenState extends State<AdminHomeScreen> {
  final _userRepository = UserRepositoryImpl();
  final _bookingRepository = BookingRepositoryImpl();
  final _courtRepository = CourtRepositoryImpl();
  
  UserEntity? _currentUser;

  @override
  void initState() {
    super.initState();
    _loadCurrentUser();
  }

  Future<void> _loadCurrentUser() async {
    _currentUser = await _userRepository.getCurrentUser();
    if (mounted) setState(() {});
  }

  Future<Map<String, int>> _loadOverviewData() async {
    final bookings = await _bookingRepository.getAllBookings();
    final users = await _userRepository.getAllUsers();
    final courts = await _courtRepository.getAllCourts();
    
    final today = DateTime.now();
    final todayBookings = bookings.where((b) => 
      b.date.year == today.year && 
      b.date.month == today.month && 
      b.date.day == today.day
    ).length;
    
    return {
      'totalBookings': bookings.length,
      'todayBookings': todayBookings,
      'totalClients': users.length,
      'totalCourts': courts.length,
    };
  }

  Future<List<_BookingWithDetails>> _loadRecentBookings() async {
    try {
      print('🔄 Loading recent bookings...');
      
      final bookings = await _bookingRepository.getAllBookings();
      print('📊 Total bookings fetched: ${bookings.length}');
      
      final users = await _userRepository.getAllUsers();
      print('👥 Total users fetched: ${users.length}');
      
      final courts = await _courtRepository.getAllCourts();
      print('🎾 Total courts fetched: ${courts.length}');
      
      if (bookings.isEmpty) {
        print('⚠️ No bookings found in the database');
        return [];
      }
      
      // Get recent bookings (last 5, sorted by date and time)
      final sortedBookings = List<BookingEntity>.from(bookings)..sort((a, b) {
        final dateCompare = b.date.compareTo(a.date);
        if (dateCompare != 0) return dateCompare;
        return b.startTime.compareTo(a.startTime);
      });
      
      print('📅 Recent bookings (sorted):');
      for (var i = 0; i < sortedBookings.take(5).length; i++) {
        final booking = sortedBookings[i];
        print('  ${i + 1}. Booking ID: ${booking.id}, Court: ${booking.courtId}, User: ${booking.userId}, Date: ${booking.date}, Status: ${booking.status}');
      }
      
      // Create booking with details list
      final result = sortedBookings.take(5).map((booking) {
        final court = courts.firstWhere((c) => c.id == booking.courtId, 
          orElse: () {
            print('⚠️ Court not found for booking ${booking.id}, courtId: ${booking.courtId}');
            return CourtModel(id: '', name: 'Unknown Court', description: '', photoUrl: '', pricePerHour: 0, createdAt: DateTime.now(), updatedAt: DateTime.now());
          });
        final user = users.firstWhere((u) => u.id == booking.userId,
          orElse: () {
            print('⚠️ User not found for booking ${booking.id}, userId: ${booking.userId}');
            return UserModel(id: '', name: 'Unknown', surname: 'User', email: '', phone: '', password: '', points: 0, isAdmin: false, createdAt: DateTime.now(), updatedAt: DateTime.now());
          });
        return _BookingWithDetails(booking: booking, court: court, user: user);
      }).toList();
      
      print('✅ Successfully loaded ${result.length} recent bookings with details');
      return result;
    } catch (e, stackTrace) {
      print('❌ Error loading recent bookings: $e');
      print('Stack trace: $stackTrace');
      return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _buildHeader(theme)),
            SliverToBoxAdapter(child: const SizedBox(height: 8)),
            SliverToBoxAdapter(
              child: FutureBuilder<Map<String, int>>(
                future: _loadOverviewData(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 24),
                      padding: const EdgeInsets.all(60),
                      child: Center(child: CircularProgressIndicator(color: theme.colorScheme.primary)),
                    );
                  }
                  
                  if (snapshot.hasError) {
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 24),
                      padding: const EdgeInsets.all(20),
                      child: Center(child: Text('Error loading overview data')),
                    );
                  }
                  
                  final data = snapshot.data ?? {};
                  return _buildStatsGrid(
                    theme,
                    data['totalBookings'] ?? 0,
                    data['todayBookings'] ?? 0,
                    data['totalClients'] ?? 0,
                    data['totalCourts'] ?? 0,
                  );
                },
              ),
            ),
            SliverToBoxAdapter(child: const SizedBox(height: 32)),
            SliverToBoxAdapter(
              child: FutureBuilder<List<_BookingWithDetails>>(
                future: _loadRecentBookings(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 24),
                      padding: const EdgeInsets.all(60),
                      child: Center(child: CircularProgressIndicator(color: theme.colorScheme.primary)),
                    );
                  }
                  
                  if (snapshot.hasError) {
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 24),
                      padding: const EdgeInsets.all(20),
                      child: Center(child: Text('Error loading reservations')),
                    );
                  }
                  
                  final bookings = snapshot.data ?? [];
                  return _buildRecentReservations(theme, bookings);
                },
              ),
            ),
            SliverToBoxAdapter(child: const SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(ThemeData theme) => Container(
    padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            'Admin Dashboard',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.onSurface,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: theme.colorScheme.shadow.withValues(alpha: 0.08),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(Icons.calendar_today, color: theme.colorScheme.primary, size: 18),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  DateFormat('EEEE, MMMM d, y').format(DateTime.now()),
                  style: TextStyle(
                    color: theme.colorScheme.onSurface,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );

  Widget _buildStatsGrid(ThemeData theme, int totalBookings, int todayBookings, int totalClients, int totalCourts) => Container(
    margin: const EdgeInsets.symmetric(horizontal: 20),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: theme.colorScheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: theme.colorScheme.outline.withValues(alpha: 0.15)),
      boxShadow: [
        BoxShadow(
          color: theme.colorScheme.shadow.withValues(alpha: 0.08),
          blurRadius: 12,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(Icons.bar_chart, color: theme.colorScheme.primary, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Overview',
                style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        LayoutBuilder(
          builder: (context, constraints) {
            final cardWidth = (constraints.maxWidth - 12) / 2;
            return Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                SizedBox(
                  width: cardWidth,
                  child: _buildStatCard(theme, 'Total Bookings', totalBookings.toString(), Icons.calendar_month),
                ),
                SizedBox(
                  width: cardWidth,
                  child: _buildStatCard(theme, 'Today\'s Bookings', todayBookings.toString(), Icons.today),
                ),
                SizedBox(
                  width: cardWidth,
                  child: _buildStatCard(theme, 'Total Clients', totalClients.toString(), Icons.people),
                ),
                SizedBox(
                  width: cardWidth,
                  child: _buildStatCard(theme, 'Available Courts', totalCourts.toString(), Icons.sports_tennis),
                ),
              ],
            );
          },
        ),
      ],
    ),
  );

  Widget _buildStatCard(ThemeData theme, String title, String value, IconData icon) {
    final numValue = int.tryParse(value) ?? 0;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOutBack,
      builder: (context, animValue, child) => Transform.scale(
        scale: 0.8 + (animValue * 0.2),
        child: Opacity(
          opacity: animValue,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  theme.colorScheme.surface,
                  theme.colorScheme.surface.withValues(alpha: 0.8),
                ],
              ),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: theme.colorScheme.outline.withValues(alpha: 0.1)),
              boxShadow: [
                BoxShadow(
                  color: theme.colorScheme.primary.withValues(alpha: 0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            theme.colorScheme.primary.withValues(alpha: 0.15),
                            theme.colorScheme.primary.withValues(alpha: 0.08),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(icon, color: theme.colorScheme.primary, size: 18),
                    ),
                    Icon(
                      Icons.arrow_upward_rounded,
                      size: 14,
                      color: theme.colorScheme.primary.withValues(alpha: 0.4),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0.0, end: numValue.toDouble()),
                    duration: const Duration(milliseconds: 1200),
                    curve: Curves.easeOutCubic,
                    builder: (context, numAnimValue, child) => Text(
                      numAnimValue.toInt().toString(),
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.onSurface,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 11,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                    height: 1.2,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  softWrap: true,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRecentReservations(ThemeData theme, List<_BookingWithDetails> recentBookings) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(Icons.history, color: theme.colorScheme.primary, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Recent Reservations',
                style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (recentBookings.isEmpty)
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 32),
              child: Column(
                children: [
                  Icon(
                    Icons.calendar_month_outlined,
                    size: 48,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.3),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'No reservations yet',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                    ),
                  ),
                ],
              ),
            ),
          )
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: recentBookings.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) => _buildReservationCard(theme, recentBookings[index]),
          ),
      ],
    ),
  );

  Widget _buildReservationCard(ThemeData theme, _BookingWithDetails bookingDetails) => TweenAnimationBuilder<double>(
    tween: Tween(begin: 0.0, end: 1.0),
    duration: const Duration(milliseconds: 500),
    curve: Curves.easeOut,
    builder: (context, value, child) => Transform.translate(
      offset: Offset(0, 20 * (1 - value)),
      child: Opacity(
        opacity: value,
        child: child,
      ),
    ),
    child: GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => BookingDetailsScreen(
          booking: bookingDetails.booking,
          court: bookingDetails.court,
          showBackButton: true,
        )),
      ),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: theme.colorScheme.outline.withValues(alpha: 0.1)),
        ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              Icons.sports_tennis,
              color: theme.colorScheme.primary,
              size: 22,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            bookingDetails.court.name,
                            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            DateFormat('MMM dd, yyyy').format(bookingDetails.booking.date),
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                      decoration: BoxDecoration(
                        color: _getStatusColor(bookingDetails.booking.status, theme).withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        bookingDetails.booking.status,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: _getStatusColor(bookingDetails.booking.status, theme),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 12,
                  runSpacing: 6,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.access_time, size: 14, color: theme.colorScheme.onSurface.withValues(alpha: 0.6)),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            '${bookingDetails.booking.startTime} - ${bookingDetails.booking.endTime}',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                              fontSize: 12,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.person_outline, size: 14, color: theme.colorScheme.onSurface.withValues(alpha: 0.6)),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            bookingDetails.user.name,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                              fontSize: 12,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
      ),
    ),
  );

  Color _getStatusColor(String status, ThemeData theme) {
    switch (status.toLowerCase()) {
      case 'confirmed':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'cancelled':
        return Colors.red;
      default:
        return theme.colorScheme.primary;
    }
  }

}
