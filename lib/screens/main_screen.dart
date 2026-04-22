import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants.dart';
import '../providers/notification_provider.dart';
import '../widgets/neu_box.dart';
import 'dashboard/dashboard_screen.dart';
import 'ticket/ticket_list_screen.dart';
import 'notification/notification_screen.dart';
import 'profile/profile_screen.dart';

/// Main Screen dengan Bottom Navigation Bar
/// Menggunakan IndexedStack untuk preserve state antar tab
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

  // List screen untuk setiap tab
  final List<Widget> _screens = [
    const DashboardScreen(),
    const TicketListScreen(),
    const NotificationScreen(),
    const ProfileScreen(),
  ];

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
    setState(() {
      _currentIndex = index;
    });
    _pageController.animateToPage(
      index,
      duration: AppAnimations.tabSwitchDuration,
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        children: _screens,
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  /// Build Neumorphic Bottom Navigation Bar
  Widget _buildBottomNavBar() {
    return Container(
      height: AppSizes.bottomNavHeight + 24, // Tambah padding bawah untuk fix overflow
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowDark,
            offset: const Offset(0, -4),
            blurRadius: 8,
          ),
          BoxShadow(
            color: AppColors.shadowLight,
            offset: const Offset(0, 4),
            blurRadius: 8,
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSizes.marginMedium,
            vertical: AppSizes.marginSmall,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                icon: Icons.dashboard_rounded,
                label: AppStrings.home,
                index: 0,
              ),
              _buildNavItem(
                icon: Icons.confirmation_number_rounded,
                label: AppStrings.tickets,
                index: 1,
              ),
              _buildNavItem(
                icon: Icons.notifications_rounded,
                label: AppStrings.notifications,
                index: 2,
                showBadge: true,
              ),
              _buildNavItem(
                icon: Icons.person_rounded,
                label: AppStrings.profile,
                index: 3,
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Build individual navigation item dengan neumorphic style
  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required int index,
    bool showBadge = false,
  }) {
    final isSelected = _currentIndex == index;

    return Expanded(
      child: GestureDetector(
        onTap: () => _onTabTapped(index),
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon container dengan glow untuk active state
            Stack(
              alignment: Alignment.center,
              children: [
                if (isSelected)
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.primaryAccent.withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),
                  ),
                Icon(
                  icon,
                  size: AppSizes.bottomNavIconSize,
                  color: isSelected
                      ? AppColors.primaryAccent
                      : AppColors.textSecondary,
                ),
                if (showBadge) ...[
                  Consumer<NotificationProvider>(
                    builder: (context, notificationProvider, _) {
                      final unreadCount = notificationProvider.unreadCount;
                      if (unreadCount == 0) return const SizedBox.shrink();

                      return Positioned(
                        top: 0,
                        right: 0,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.error,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.error.withOpacity(0.5),
                                blurRadius: 4,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                          constraints: BoxConstraints(
                            minWidth: 18,
                            minHeight: 18,
                          ),
                          child: Center(
                            child: Text(
                              unreadCount > 9 ? '9+' : '$unreadCount',
                              style: TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: AppSizes.fontSmall - 2,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ],
            ),
            Spacer(flex: 1),
            // Label
            Text(
              label,
              style: TextStyle(
                color: isSelected
                    ? AppColors.primaryAccent
                    : AppColors.textSecondary,
                fontSize: AppSizes.fontSmall,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                fontFamily: 'Poppins',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
