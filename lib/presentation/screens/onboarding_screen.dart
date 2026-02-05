import 'package:flutter/material.dart';
import 'package:rallyup/presentation/screens/login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:rallyup/l10n/app_localizations.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> with TickerProviderStateMixin {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  late AnimationController _animationController;

  List<OnboardingPage> _getPages(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return [
      OnboardingPage(
        icon: Icons.sports_tennis,
        emoji: '🎾',
        title: l10n.findPerfectCourt,
        description: l10n.findPerfectCourtDesc,
        accentColor: theme.colorScheme.primary,
      ),
      OnboardingPage(
        icon: Icons.calendar_month,
        emoji: '📅',
        title: l10n.bookInstantly,
        description: l10n.bookInstantlyDesc,
        accentColor: theme.colorScheme.secondary,
      ),
      OnboardingPage(
        icon: Icons.payment,
        emoji: '💳',
        title: l10n.payYourWay,
        description: l10n.payYourWayDesc,
        accentColor: theme.colorScheme.tertiary,
      ),
    ];
  }

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(vsync: this, duration: const Duration(milliseconds: 300));
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    setState(() => _currentPage = index);
    _animationController.reset();
    _animationController.forward();
  }

  Future<void> _completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('hasSeenOnboarding', true);
    if (!mounted) return;
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final pages = _getPages(context);
    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: _currentPage < pages.length - 1 ? TextButton(
                  onPressed: _completeOnboarding,
                  style: TextButton.styleFrom(
                    foregroundColor: theme.colorScheme.onSurface,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    backgroundColor: theme.colorScheme.surfaceContainerHighest,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text(l10n.skip, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                ) : const SizedBox(height: 48),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: _onPageChanged,
                itemCount: pages.length,
                itemBuilder: (context, index) => OnboardingPageWidget(page: pages[index], animation: _animationController),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(32, 0, 32, 48),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(pages.length, (index) => AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: _currentPage == index ? 32 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: _currentPage == index ? pages[_currentPage].accentColor : theme.colorScheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    )),
                  ),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_currentPage == pages.length - 1) {
                          _completeOnboarding();
                        } else {
                          _pageController.nextPage(duration: const Duration(milliseconds: 400), curve: Curves.easeInOutCubic);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: pages[_currentPage].accentColor,
                        foregroundColor: theme.colorScheme.onPrimary,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        elevation: 0,
                        shadowColor: pages[_currentPage].accentColor.withValues(alpha: 0.4),
                      ),
                      child: Text(_currentPage == pages.length - 1 ? l10n.getStarted : l10n.next, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class OnboardingPage {
  final IconData icon;
  final String emoji;
  final String title;
  final String description;
  final Color accentColor;

  OnboardingPage({required this.icon, required this.emoji, required this.title, required this.description, required this.accentColor});
}

class OnboardingPageWidget extends StatelessWidget {
  final OnboardingPage page;
  final AnimationController animation;

  const OnboardingPageWidget({super.key, required this.page, required this.animation});

  @override
  Widget build(BuildContext context) {
    final fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(parent: animation, curve: const Interval(0.0, 0.7, curve: Curves.easeOut)));
    final slideAnimation = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(CurvedAnimation(parent: animation, curve: const Interval(0.0, 0.7, curve: Curves.easeOut)));
    final scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(CurvedAnimation(parent: animation, curve: const Interval(0.0, 0.7, curve: Curves.elasticOut)));
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ScaleTransition(
            scale: scaleAnimation,
            child: FadeTransition(
              opacity: fadeAnimation,
              child: Container(
                width: 180,
                height: 180,
                decoration: BoxDecoration(
                  color: page.accentColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(90),
                  border: Border.all(color: page.accentColor.withValues(alpha: 0.3), width: 3),
                  boxShadow: [
                    BoxShadow(
                      color: page.accentColor.withValues(alpha: 0.2),
                      blurRadius: 30,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(page.emoji, style: const TextStyle(fontSize: 90)),
                ),
              ),
            ),
          ),
          const SizedBox(height: 70),
          SlideTransition(
            position: slideAnimation,
            child: FadeTransition(
              opacity: fadeAnimation,
              child: Column(
                children: [
                  Text(page.title, style: TextStyle(fontSize: 34, fontWeight: FontWeight.w800, color: Theme.of(context).colorScheme.onSurface, height: 1.2, letterSpacing: -0.5), textAlign: TextAlign.center),
                  const SizedBox(height: 24),
                  Text(page.description, style: TextStyle(fontSize: 17, color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7), height: 1.7, letterSpacing: 0.2), textAlign: TextAlign.center),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
