import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:rallyup/domain/entities/court_entity.dart';
import 'package:rallyup/data/repositories/booking_repository_impl.dart';
import 'package:rallyup/presentation/screens/booking_screen.dart';
import 'package:rallyup/l10n/app_localizations.dart';

class CourtDetailsScreen extends StatefulWidget {
  final CourtEntity court;
  final DateTime selectedDate;

  const CourtDetailsScreen({super.key, required this.court, required this.selectedDate});

  @override
  State<CourtDetailsScreen> createState() => _CourtDetailsScreenState();
}

class _CourtDetailsScreenState extends State<CourtDetailsScreen> with TickerProviderStateMixin {
  final _bookingRepository = BookingRepositoryImpl();
  final List<String> _timeSlots = ['08:00', '09:00', '10:00', '11:00', '12:00', '13:00', '14:00', '15:00', '16:00', '17:00', '18:00', '19:00', '20:00', '21:00', '22:00'];
  Set<String> _bookedSlots = {};
  bool _isLoading = true;
  String? _selectedSlot;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnimation = CurvedAnimation(parent: _fadeController, curve: Curves.easeIn);
    _fadeController.forward();
    _loadBookings();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  Future<void> _loadBookings() async {
    setState(() => _isLoading = true);
    final bookings = await _bookingRepository.getCourtBookings(widget.court.id, widget.selectedDate);
    _bookedSlots = bookings.map((b) => b.startTime).toSet();
    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final availableSlots = _timeSlots.where((slot) => !_bookedSlots.contains(slot)).length;
    
    return Scaffold(
      body: Stack(
        children: [
          CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 320,
            pinned: true,
            stretch: true,
            backgroundColor: theme.colorScheme.primary,
            leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.3),
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              stretchModes: const [StretchMode.zoomBackground, StretchMode.blurBackground],
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Hero(
                    tag: 'court-${widget.court.id}',
                    child: Image.network(
                      widget.court.photoUrl,
                      fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Container(
                        color: theme.colorScheme.surface,
                        child: Center(
                          child: CircularProgressIndicator(
                            value: loadingProgress.expectedTotalBytes != null 
                                ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes! 
                                : null,
                          ),
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: theme.colorScheme.surfaceContainerHighest,
                      child: Icon(Icons.broken_image, size: 80, color: theme.colorScheme.onSurface.withValues(alpha: 0.3)),
                    ),
                  ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.7),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: 7,
                    right: 20,
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () => showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: Text(l10n.aboutThisCourt),
                            content: Text(widget.court.description),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: Text(l10n.close),
                              ),
                            ],
                          ),
                        ),
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.info_outline, color: Colors.white, size: 20),
                              const SizedBox(width: 6),
                              Text(
                                l10n.details,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 20,
                    left: 20,
                    right: 20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.court.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            shadows: [Shadow(color: Colors.black45, blurRadius: 8)],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: theme.colorScheme.primary,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.attach_money, color: theme.colorScheme.onPrimary, size: 18),
                                  Text(
                                    '${widget.court.pricePerHour.toStringAsFixed(0)} TND/h',
                                    style: TextStyle(
                                      color: theme.colorScheme.onPrimary,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: availableSlots > 5 ? Colors.green : Colors.orange,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.event_available, color: Colors.white, size: 18),
                                  const SizedBox(width: 4),
                                  Text(
                                    '$availableSlots ${l10n.slots}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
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
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        l10n.chooseTimeSlot,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.calendar_today, size: 16, color: theme.colorScheme.onPrimary),
                            const SizedBox(width: 6),
                            Text(
                              DateFormat('MMM dd').format(widget.selectedDate),
                              style: TextStyle(
                                color: theme.colorScheme.onPrimary,
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  if (_isLoading)
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.all(40),
                        child: CircularProgressIndicator(color: theme.colorScheme.primary),
                      ),
                    )
                  else
                    FadeTransition(
                      opacity: _fadeAnimation,
                      child: TimeSlotsGrid(
                        timeSlots: _timeSlots,
                        bookedSlots: _bookedSlots,
                        selectedSlot: _selectedSlot,
                        onSlotTap: (slot) => setState(() => _selectedSlot = slot),
                        theme: theme,
                      ),
                    ),
                  const SizedBox(height: 32),
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0.0, end: 1.0),
                    duration: const Duration(milliseconds: 800),
                    curve: Curves.easeOut,
                    builder: (context, value, child) => Opacity(
                      opacity: value,
                      child: Transform.translate(
                        offset: Offset(0, 30 * (1 - value)),
                        child: child,
                      ),
                    ),
                    child: FacilitiesSection(theme: theme),
                  ),
                  SizedBox(height: _selectedSlot != null ? 120 : 20),
                ],
              ),
            ),
          ),
        ],
      ),
          if (_selectedSlot != null)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.0, end: 1.0),
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeOutCubic,
                builder: (context, value, child) => Transform.translate(
                  offset: Offset(0, 100 * (1 - value)),
                  child: child,
                ),
                child: TimeSlotConfirmButton(
                  selectedTime: _selectedSlot!,
                  price: widget.court.pricePerHour,
                  onConfirm: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BookingScreen(
                        court: widget.court,
                        selectedDate: widget.selectedDate,
                        startTime: _selectedSlot!,
                      ),
                    ),
                  ),
                  theme: theme,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class CourtInfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String content;
  final ThemeData theme;

  const CourtInfoCard({
    super.key,
    required this.icon,
    required this.title,
    required this.content,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [
          theme.colorScheme.primaryContainer.withValues(alpha: 0.3),
          theme.colorScheme.secondaryContainer.withValues(alpha: 0.2),
        ],
      ),
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: theme.colorScheme.primary.withValues(alpha: 0.2)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: theme.colorScheme.primary, size: 24),
            ),
            const SizedBox(width: 12),
            Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          content,
          style: theme.textTheme.bodyMedium?.copyWith(
            height: 1.6,
            color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
          ),
        ),
      ],
    ),
  );
}

class FacilitiesSection extends StatelessWidget {
  final ThemeData theme;

  const FacilitiesSection({super.key, required this.theme});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.facilities,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            FacilityTag(
              icon: Icons.lightbulb_outline,
              label: l10n.ledLighting,
              theme: theme,
            ),
            FacilityTag(
              icon: Icons.grass,
              label: l10n.premiumTurf,
              theme: theme,
            ),
            FacilityTag(
              icon: Icons.shower,
              label: l10n.shower,
              theme: theme,
            ),
            FacilityTag(
              icon: Icons.local_parking,
              label: l10n.parking,
              theme: theme,
            ),
          ],
        ),
      ],
    );
  }
}

class FacilityTag extends StatelessWidget {
  final IconData icon;
  final String label;
  final ThemeData theme;

  const FacilityTag({
    super.key,
    required this.icon,
    required this.label,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
    decoration: BoxDecoration(
      color: theme.colorScheme.primaryContainer,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: theme.colorScheme.primary, size: 18),
        const SizedBox(width: 8),
        Text(
          label,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: theme.colorScheme.primary,
          ),
        ),
      ],
    ),
  );
}

class TimeSlotsGrid extends StatefulWidget {
  final List<String> timeSlots;
  final Set<String> bookedSlots;
  final String? selectedSlot;
  final Function(String) onSlotTap;
  final ThemeData theme;

  const TimeSlotsGrid({
    super.key,
    required this.timeSlots,
    required this.bookedSlots,
    this.selectedSlot,
    required this.onSlotTap,
    required this.theme,
  });

  @override
  State<TimeSlotsGrid> createState() => _TimeSlotsGridState();
}

class _TimeSlotsGridState extends State<TimeSlotsGrid> {
  bool _isBookedExpanded = false;

  @override
  Widget build(BuildContext context) {
    final availableSlots = widget.timeSlots.where((slot) => !widget.bookedSlots.contains(slot)).toList();
    final bookedSlotsList = widget.timeSlots.where((slot) => widget.bookedSlots.contains(slot)).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (availableSlots.isNotEmpty) ...[
          Row(
            children: [
              Container(
                width: 4,
                height: 20,
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${AppLocalizations.of(context).availableSlots} (${availableSlots.length})',
                style: widget.theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, constraints) {
              final availableWidth = constraints.maxWidth;
              final spacing = 12.0;
              final columns = 3;
              final chipWidth = (availableWidth - (spacing * (columns - 1))) / columns;
              
              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: availableSlots.map((slot) => SizedBox(
                  width: chipWidth,
                  child: TimeSlotChip(
                    time: slot,
                    isBooked: false,
                    isSelected: widget.selectedSlot == slot,
                    onTap: () => widget.onSlotTap(slot),
                    theme: widget.theme,
                  ),
                )).toList(),
              );
            },
          ),
          const SizedBox(height: 24),
        ],
        if (bookedSlotsList.isNotEmpty) ...[
          InkWell(
            onTap: () => setState(() => _isBookedExpanded = !_isBookedExpanded),
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Container(
                    width: 4,
                    height: 20,
                    decoration: BoxDecoration(
                      color: widget.theme.colorScheme.error,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${AppLocalizations.of(context).bookedSlots} (${bookedSlotsList.length})',
                    style: widget.theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: widget.theme.colorScheme.error,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    _isBookedExpanded ? Icons.expand_less : Icons.expand_more,
                    color: widget.theme.colorScheme.error,
                  ),
                ],
              ),
            ),
          ),
          if (_isBookedExpanded) ...[
            const SizedBox(height: 12),
            LayoutBuilder(
              builder: (context, constraints) {
                final availableWidth = constraints.maxWidth;
                final spacing = 12.0;
                final columns = 3;
                final chipWidth = (availableWidth - (spacing * (columns - 1))) / columns;
                
                return Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: bookedSlotsList.map((slot) => SizedBox(
                    width: chipWidth,
                    child: TimeSlotChip(
                      time: slot,
                      isBooked: true,
                      onTap: null,
                      theme: widget.theme,
                    ),
                  )).toList(),
                );
              },
            ),
          ],
        ],
        if (availableSlots.isEmpty && bookedSlotsList.isEmpty)
          Center(
            child: Padding(
              padding: const EdgeInsets.all(40),
              child: Column(
                children: [
                  Icon(Icons.event_busy, size: 64, color: widget.theme.colorScheme.outline),
                  const SizedBox(height: 16),
                  Text(
                    AppLocalizations.of(context).noTimeSlotsAvailable,
                    style: widget.theme.textTheme.bodyLarge?.copyWith(
                      color: widget.theme.colorScheme.onSurface.withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class TimeSlotChip extends StatefulWidget {
  final String time;
  final bool isBooked;
  final bool isSelected;
  final VoidCallback? onTap;
  final ThemeData theme;

  const TimeSlotChip({
    super.key,
    required this.time,
    required this.isBooked,
    this.isSelected = false,
    this.onTap,
    required this.theme,
  });

  @override
  State<TimeSlotChip> createState() => _TimeSlotChipState();
}

class _TimeSlotChipState extends State<TimeSlotChip> with SingleTickerProviderStateMixin {
  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ScaleTransition(
    scale: _scaleAnimation,
    child: Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: widget.onTap,
        onTapDown: (_) => _scaleController.forward(),
        onTapUp: (_) => _scaleController.reverse(),
        onTapCancel: () => _scaleController.reverse(),
        borderRadius: BorderRadius.circular(12),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          decoration: BoxDecoration(
            gradient: widget.isSelected
                ? LinearGradient(
                    colors: [
                      widget.theme.colorScheme.primary,
                      widget.theme.colorScheme.primary.withValues(alpha: 0.8),
                    ],
                  )
                : null,
            color: widget.isBooked 
                ? widget.theme.colorScheme.surface 
                : widget.isSelected 
                    ? null 
                    : widget.theme.colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(12),
            border: widget.isBooked || widget.isSelected
                ? Border.all(
                    color: widget.isBooked
                        ? widget.theme.colorScheme.outline.withValues(alpha: 0.3)
                        : widget.theme.colorScheme.primary,
                    width: 2,
                  )
                : null,

            boxShadow: widget.isBooked
                ? null
                : widget.isSelected
                    ? [
                        BoxShadow(
                          color: widget.theme.colorScheme.primary.withValues(alpha: 0.3),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : [
                        BoxShadow(
                          color: widget.theme.colorScheme.shadow.withValues(alpha: 0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, animation) => ScaleTransition(
                  scale: animation,
                  child: child,
                ),
                child: Icon(
                  widget.isBooked 
                      ? Icons.lock 
                      : widget.isSelected 
                          ? Icons.check_circle 
                          : Icons.access_time,
                  key: ValueKey(widget.isSelected),
                  size: 16,
                  color: widget.isBooked
                      ? widget.theme.colorScheme.onSurface.withValues(alpha: 0.4)
                      : widget.isSelected
                          ? widget.theme.colorScheme.onPrimary
                          : widget.theme.colorScheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  widget.time,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: widget.isBooked
                        ? widget.theme.colorScheme.onSurface.withValues(alpha: 0.4)
                        : widget.isSelected
                            ? widget.theme.colorScheme.onPrimary
                            : widget.theme.colorScheme.onPrimaryContainer,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class TimeSlotConfirmButton extends StatelessWidget {
  final String selectedTime;
  final double price;
  final VoidCallback onConfirm;
  final ThemeData theme;

  const TimeSlotConfirmButton({
    super.key,
    required this.selectedTime,
    required this.price,
    required this.onConfirm,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: theme.colorScheme.surface,
      boxShadow: [
        BoxShadow(
          color: theme.colorScheme.shadow.withValues(alpha: 0.1),
          blurRadius: 20,
          offset: const Offset(0, -4),
        ),
      ],
    ),
    child: SafeArea(
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  AppLocalizations.of(context).selectedTime,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.schedule, size: 18, color: theme.colorScheme.primary),
                    const SizedBox(width: 6),
                    Text(
                      selectedTime,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '• ${price.toStringAsFixed(0)} TND',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            width: 155,
            height: 56,
            child: ElevatedButton(
              onPressed: onConfirm,
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.colorScheme.primary,
                foregroundColor: theme.colorScheme.onPrimary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: Text(
                      AppLocalizations.of(context).continueBtn,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.onPrimary,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Icon(Icons.arrow_forward, size: 15, color: theme.colorScheme.onPrimary),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
