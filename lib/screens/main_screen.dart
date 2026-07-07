import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/app_router.dart';
import '../../providers/notification_provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/theme_provider.dart';
import '../../widgets/ios/ios_bottom_nav.dart';
import 'dashboard/dashboard_screen.dart';
import 'admin/admin_dashboard_screen.dart';
import 'ticket/ticket_list_screen.dart';
import 'notification/notification_screen.dart';
import 'profile/profile_screen.dart';

/// Main Screen with iOS Minimalist Bottom Navigation Bar
/// Uses PageView for smooth transitions
class MainScreen extends StatefulWidget {
  final int initialIndex;

  const MainScreen({
    super.key,
    this.initialIndex = 0,
  });

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late int _currentIndex;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: _currentIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onTabTapped(int index) {
    // Handle Plus button (index 2)
    if (index == 2) {
      AppRouter.navigateToCreateTicket(context);
      return;
    }

    // Adjust index for screens list (skip the FAB position)
    final int screenIndex = index > 2 ? index - 1 : index;

    setState(() {
      _currentIndex = index;
    });
    _pageController.animateToPage(
      screenIndex,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final authProvider = context.watch<AuthProvider>();

    // Show admin dashboard for admin users, regular dashboard for others
    final dashboardScreen = authProvider.isAdmin
        ? const AdminDashboardScreen()
        : const DashboardScreen();

    // List of screens untuk setiap tab (tanpa Plus button)
    final List<Widget> _screens = [
      dashboardScreen,
      const TicketListScreen(),
      const NotificationScreen(),
      const ProfileScreen(),
    ];

    // Navigation destinations - 5 items dengan FAB Plus di tengah
    final destinations = [
      const IosNavDestination(
        icon: CupertinoIcons.house,
        activeIcon: CupertinoIcons.house_fill,
        label: 'Beranda',
      ),
      const IosNavDestination(
        icon: CupertinoIcons.ticket,
        activeIcon: CupertinoIcons.ticket_fill,
        label: 'Tiket',
      ),
      // Plus button - FAB di tengah
      const IosNavDestination(
        icon: CupertinoIcons.add,
        activeIcon: CupertinoIcons.add,
        label: '',
        isFab: true,
      ),
      const IosNavDestination(
        icon: CupertinoIcons.bell,
        activeIcon: CupertinoIcons.bell_fill,
        label: 'Notif',
      ),
      const IosNavDestination(
        icon: CupertinoIcons.person,
        activeIcon: CupertinoIcons.person_fill,
        label: 'Profil',
      ),
    ];

    return Scaffold(
      backgroundColor: themeProvider.isDark
          ? const Color(0xFF000000)
          : const Color(0xFFF2F2F7),
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            // Convert screen index to destination index (account for FAB)
            _currentIndex = index >= 2 ? index + 1 : index;
          });
        },
        children: _screens,
      ),
      bottomNavigationBar: Consumer<NotificationProvider>(
        builder: (context, notificationProvider, _) {
          // Create badge counts map - Notifikasi di index 3 (setelah Plus button)
          final badgeCounts = <int, int>{
            3: notificationProvider.unreadCount,
          };

          return IosBottomNavBarWithBadge(
            currentIndex: _currentIndex,
            onTap: _onTabTapped,
            destinations: destinations,
            badgeCounts: badgeCounts,
          );
        },
      ),
    );
  }
}
