import 'package:flutter/material.dart';
import 'package:rallyup/presentation/screens/admin_reservations_screen.dart';
import 'package:rallyup/presentation/screens/admin_points_screen.dart';
import 'package:rallyup/presentation/screens/admin_clients_screen.dart';
import 'package:rallyup/l10n/app_localizations.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.adminDashboard),
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.adminPanel, style: theme.textTheme.displaySmall?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(l10n.manageReservationsPoints, style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.6))),
            const SizedBox(height: 32),
            AdminDashboardCard(
              icon: Icons.calendar_today,
              title: l10n.reservations,
              subtitle: l10n.viewManageBookings,
              color: theme.colorScheme.primary,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AdminReservationsScreen())),
            ),
            const SizedBox(height: 16),
            AdminDashboardCard(
              icon: Icons.account_balance_wallet,
              title: l10n.pointsManagement,
              subtitle: l10n.rechargeUserPoints,
              color: theme.colorScheme.secondary,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AdminPointsScreen())),
            ),
            const SizedBox(height: 16),
            AdminDashboardCard(
              icon: Icons.people,
              title: l10n.clientManagement,
              subtitle: l10n.viewUsersBookingHistory,
              color: theme.colorScheme.tertiary,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AdminClientsScreen())),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class AdminDashboardCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const AdminDashboardCard({super.key, required this.icon, required this.title, required this.subtitle, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 32, color: color),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(subtitle, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.6))),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: theme.colorScheme.onSurface.withValues(alpha: 0.4)),
          ],
        ),
      ),
    );
  }
}
