import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shimmer/shimmer.dart';
import 'package:rallyup/data/repositories/user_repository_impl.dart';
import 'package:rallyup/data/repositories/booking_repository_impl.dart';
import 'package:rallyup/data/repositories/court_repository_impl.dart';
import 'package:rallyup/domain/entities/booking_entity.dart';
import 'package:rallyup/domain/entities/court_entity.dart';
import 'package:rallyup/presentation/screens/booking_details_screen.dart';

class BookingHistoryScreen extends StatefulWidget {
  const BookingHistoryScreen({super.key});

  @override
  State<BookingHistoryScreen> createState() => _BookingHistoryScreenState();
}

class _BookingHistoryScreenState extends State<BookingHistoryScreen> {
  final _userRepository = UserRepositoryImpl();
  final _bookingRepository = BookingRepositoryImpl();
  final _courtRepository = CourtRepositoryImpl();
  List<BookingEntity> _allBookings = [];
  List<BookingEntity> _filteredBookings = [];
  bool _isLoading = true;
  String _selectedFilter = 'all';

  @override
  void initState() {
    super.initState();
    _loadBookings();
  }

  Future<void> _loadBookings() async {
    setState(() => _isLoading = true);
    final user = await _userRepository.getCurrentUser();
    if (user != null) {
      _allBookings = await _bookingRepository.getUserBookings(user.id);
      _allBookings.sort((a, b) => b.date.compareTo(a.date));
      _applyFilter();
    }
    setState(() => _isLoading = false);
  }

  void _applyFilter() {
    final now = DateTime.now();
    setState(() {
      switch (_selectedFilter) {
        case 'upcoming':
          _filteredBookings = _allBookings.where((b) => 
            b.date.isAfter(now.subtract(const Duration(days: 1))) && 
            b.status != 'cancelled'
          ).toList();
          break;
        case 'completed':
          _filteredBookings = _allBookings.where((b) => 
            b.date.isBefore(now.subtract(const Duration(days: 1))) && 
            b.status != 'cancelled'
          ).toList();
          break;
        case 'cancelled':
          _filteredBookings = _allBookings.where((b) => b.status == 'cancelled').toList();
          break;
        default:
          _filteredBookings = List.from(_allBookings);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: const Text('My Bookings', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
        automaticallyImplyLeading: false,
        elevation: 0,
      ),
      body: Column(
        children: [
          FilterChipsSection(
            selectedFilter: _selectedFilter,
            onFilterChanged: (filter) {
              setState(() => _selectedFilter = filter);
              _applyFilter();
            },
            allCount: _allBookings.length,
            upcomingCount: _allBookings.where((b) => 
              b.date.isAfter(DateTime.now().subtract(const Duration(days: 1))) && 
              b.status != 'cancelled'
            ).length,
            completedCount: _allBookings.where((b) => 
              b.date.isBefore(DateTime.now().subtract(const Duration(days: 1))) && 
              b.status != 'cancelled'
            ).length,
            cancelledCount: _allBookings.where((b) => b.status == 'cancelled').length,
          ),
          const SizedBox(height: 16),
          Expanded(
            child: _isLoading
                ? _buildShimmerLoading()
                : _filteredBookings.isEmpty
                    ? _buildEmptyState(theme)
                    : RefreshIndicator(
                        onRefresh: _loadBookings,
                        child: ListView.builder(
                          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                          itemCount: _filteredBookings.length,
                          itemBuilder: (context, index) => Padding(
                            padding: const EdgeInsets.only(bottom: 20),
                            child: BookingHistoryCard(
                              booking: _filteredBookings[index],
                              courtRepository: _courtRepository,
                            ),
                          ),
                        ),
                      ),
          ),
        ],
      ),
    );
  }

  Widget _buildShimmerLoading() {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      itemCount: 5,
      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Shimmer.fromColors(
          baseColor: isDark ? Colors.grey[800]! : Colors.grey[300]!,
          highlightColor: isDark ? Colors.grey[700]! : Colors.grey[100]!,
          child: Container(
            height: 75,
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(ThemeData theme) {
    String message;
    String submessage;
    IconData icon;
    
    switch (_selectedFilter) {
      case 'upcoming':
        icon = Icons.event_available;
        message = 'No upcoming bookings';
        submessage = 'Book a court to see it here';
        break;
      case 'completed':
        icon = Icons.history;
        message = 'No completed bookings';
        submessage = 'Your past bookings will appear here';
        break;
      case 'cancelled':
        icon = Icons.event_busy;
        message = 'No cancelled bookings';
        submessage = 'Cancelled bookings will appear here';
        break;
      default:
        icon = Icons.calendar_today_outlined;
        message = 'No bookings yet';
        submessage = 'Start booking your favorite courts';
    }

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 60, color: theme.colorScheme.primary.withValues(alpha: 0.4)),
          ),
          const SizedBox(height: 24),
          Text(
            message,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            submessage,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
        ],
      ),
    );
  }
}

class FilterChipsSection extends StatelessWidget {
  final String selectedFilter;
  final Function(String) onFilterChanged;
  final int allCount;
  final int upcomingCount;
  final int completedCount;
  final int cancelledCount;

  const FilterChipsSection({
    super.key,
    required this.selectedFilter,
    required this.onFilterChanged,
    required this.allCount,
    required this.upcomingCount,
    required this.completedCount,
    required this.cancelledCount,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            _FilterChip(
              label: 'All',
              count: allCount,
              isSelected: selectedFilter == 'all',
              onTap: () => onFilterChanged('all'),
            ),
            const SizedBox(width: 8),
            _FilterChip(
              label: 'Upcoming',
              count: upcomingCount,
              isSelected: selectedFilter == 'upcoming',
              onTap: () => onFilterChanged('upcoming'),
            ),
            const SizedBox(width: 8),
            _FilterChip(
              label: 'Completed',
              count: completedCount,
              isSelected: selectedFilter == 'completed',
              onTap: () => onFilterChanged('completed'),
            ),
            const SizedBox(width: 8),
            _FilterChip(
              label: 'Cancelled',
              count: cancelledCount,
              isSelected: selectedFilter == 'cancelled',
              onTap: () => onFilterChanged('cancelled'),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final int count;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.count,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected 
            ? theme.colorScheme.primary 
            : theme.colorScheme.surface,
          border: Border.all(
            color: isSelected 
              ? theme.colorScheme.primary 
              : theme.colorScheme.onSurface.withValues(alpha: 0.2),
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: isSelected 
                  ? theme.colorScheme.onPrimary 
                  : theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: isSelected 
                  ? theme.colorScheme.onPrimary.withValues(alpha: 0.25) 
                  : theme.colorScheme.primary.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                count.toString(),
                style: theme.textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: isSelected 
                    ? theme.colorScheme.onPrimary 
                    : theme.colorScheme.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BookingHistoryCard extends StatelessWidget {
  final BookingEntity booking;
  final CourtRepositoryImpl courtRepository;

  const BookingHistoryCard({super.key, required this.booking, required this.courtRepository});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final now = DateTime.now();
    final isPast = booking.date.isBefore(now.subtract(const Duration(days: 1)));
    final isCancelled = booking.status == 'cancelled';
    final isUpcoming = !isPast && !isCancelled;

    Color statusColor;
    String statusText;
    IconData statusIcon;

    final isDark = theme.brightness == Brightness.dark;
    
    if (isCancelled) {
      statusColor = theme.colorScheme.error;
      statusText = 'Cancelled';
      statusIcon = Icons.cancel_outlined;
    } else if (isUpcoming) {
      statusColor = isDark ? const Color(0xFF4CAF50) : const Color(0xFF34C759);
      statusText = 'Upcoming';
      statusIcon = Icons.event_available;
    } else {
      statusColor = isDark ? Colors.grey[400]! : Colors.grey[600]!;
      statusText = 'Completed';
      statusIcon = Icons.check_circle_outline;
    }

    return FutureBuilder<CourtEntity?>(
      future: courtRepository.getCourtById(booking.courtId),
      builder: (context, snapshot) {
        final court = snapshot.data;
        return GestureDetector(
          onTap: () {
            if (court != null) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BookingDetailsScreen(
                    booking: booking,
                    court: court,
                    showBackButton: true,
                  ),
                ),
              );
            }
          },
          child: Container(
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: IntrinsicHeight(
                child: Row(
                  children: [
                    Container(
                      width: 4,
                      color: statusColor,
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          court?.name ?? 'Loading...',
                                          style: theme.textTheme.titleMedium?.copyWith(
                                            fontWeight: FontWeight.w700,
                                            fontSize: 15,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.calendar_today_rounded,
                                        size: 13,
                                        color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                                      ),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        child: Text(
                                          DateFormat('MMM dd, yyyy').format(booking.date),
                                          style: theme.textTheme.bodySmall?.copyWith(
                                            fontSize: 12,
                                            color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.access_time_rounded,
                                        size: 13,
                                        color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        '${booking.startTime} - ${booking.endTime}',
                                        style: theme.textTheme.bodySmall?.copyWith(
                                          fontSize: 12,
                                          color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Icon(
                                        Icons.payments_rounded,
                                        size: 13,
                                        color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        '${booking.totalPrice.toStringAsFixed(0)} TND',
                                        style: theme.textTheme.bodySmall?.copyWith(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: theme.colorScheme.primary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: statusColor.withValues(alpha: 0.15),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(statusIcon, size: 11, color: statusColor),
                                      const SizedBox(width: 4),
                                      Text(
                                        statusText,
                                        style: theme.textTheme.labelSmall?.copyWith(
                                          fontWeight: FontWeight.w600,
                                          color: statusColor,
                                          fontSize: 10,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const Spacer(),
                                Icon(
                                  Icons.chevron_right_rounded,
                                  size: 20,
                                  color: theme.colorScheme.onSurface.withValues(alpha: 0.3),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const InfoRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Icon(
            icon,
            size: 16,
            color: theme.colorScheme.primary,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                  fontSize: 10,
                ),
              ),
              const SizedBox(height: 1),
              Text(
                value,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

