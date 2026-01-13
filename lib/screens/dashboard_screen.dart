import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../config/app_theme.dart';
import '../config/app_routes.dart';
import '../controllers/auth_controller.dart';
import '../controllers/athlete_controller.dart';
import '../controllers/notification_controller.dart';
import '../widgets/athlete_card.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/empty_state_widget.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AthleteController>().loadAthletes();
      context.read<NotificationController>().loadNotifications();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              context.read<AuthController>().logout();
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.login,
                (route) => false,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.errorColor,
            ),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Dashboard',
        showBackButton: false,
        actions: [
          Consumer<NotificationController>(
            builder: (context, notifController, _) {
              return Stack(
                children: [
                  IconButton(
                    icon: const Icon(Icons.notifications_outlined),
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.notifications);
                    },
                  ),
                  if (notifController.unreadCount > 0)
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: AppTheme.errorColor,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '${notifController.unreadCount}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            onSelected: (value) {
              if (value == 'logout') {
                _showLogoutDialog();
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'profile',
                child: Row(
                  children: [
                    Icon(Icons.person_outline, color: AppTheme.textSecondary),
                    SizedBox(width: 8),
                    Text('Profile'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'settings',
                child: Row(
                  children: [
                    Icon(Icons.settings_outlined, color: AppTheme.textSecondary),
                    SizedBox(width: 8),
                    Text('Settings'),
                  ],
                ),
              ),
              const PopupMenuDivider(),
              const PopupMenuItem(
                value: 'logout',
                child: Row(
                  children: [
                    Icon(Icons.logout, color: AppTheme.errorColor),
                    SizedBox(width: 8),
                    Text('Logout', style: TextStyle(color: AppTheme.errorColor)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: Column(
              children: [
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search athletes...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchController.clear();
                              context.read<AthleteController>().searchAthletes('');
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: AppTheme.backgroundColor,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onChanged: (value) {
                    context.read<AthleteController>().searchAthletes(value);
                  },
                ),
                const SizedBox(height: 12),
                Consumer<AthleteController>(
                  builder: (context, athleteController, _) {
                    return SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _buildFilterChip(
                            'All',
                            athleteController.selectedRiskFilter == null,
                            () => athleteController.filterByRisk(null),
                          ),
                          const SizedBox(width: 8),
                          _buildFilterChip(
                            'Low Risk',
                            athleteController.selectedRiskFilter == 'Low',
                            () => athleteController.filterByRisk('Low'),
                            AppTheme.lowRiskColor,
                          ),
                          const SizedBox(width: 8),
                          _buildFilterChip(
                            'Medium Risk',
                            athleteController.selectedRiskFilter == 'Medium',
                            () => athleteController.filterByRisk('Medium'),
                            AppTheme.mediumRiskColor,
                          ),
                          const SizedBox(width: 8),
                          _buildFilterChip(
                            'High Risk',
                            athleteController.selectedRiskFilter == 'High',
                            () => athleteController.filterByRisk('High'),
                            AppTheme.highRiskColor,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: Consumer<AthleteController>(
              builder: (context, athleteController, _) {
                if (athleteController.isLoading) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (athleteController.athletes.isEmpty) {
                  return EmptyStateWidget(
                    icon: Icons.people_outline,
                    title: 'No Athletes Found',
                    message: athleteController.searchQuery.isNotEmpty
                        ? 'No athletes match your search criteria'
                        : 'Start by adding athletes to your roster',
                    actionLabel: athleteController.searchQuery.isNotEmpty
                        ? 'Clear Filters'
                        : null,
                    onAction: athleteController.searchQuery.isNotEmpty
                        ? () {
                            _searchController.clear();
                            athleteController.clearFilters();
                          }
                        : null,
                  );
                }

                return AnimationLimiter(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: athleteController.athletes.length,
                    itemBuilder: (context, index) {
                      final athlete = athleteController.athletes[index];
                      return AnimationConfiguration.staggeredList(
                        position: index,
                        duration: const Duration(milliseconds: 375),
                        child: SlideAnimation(
                          verticalOffset: 50.0,
                          child: FadeInAnimation(
                            child: AthleteCard(
                              athlete: athlete,
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  AppRoutes.athleteDetail,
                                  arguments: athlete,
                                );
                              },
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(
    String label,
    bool isSelected,
    VoidCallback onTap, [
    Color? color,
  ]) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? (color ?? AppTheme.primaryColor)
              : (color ?? AppTheme.primaryColor).withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: color ?? AppTheme.primaryColor,
            width: 1,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : (color ?? AppTheme.primaryColor),
            fontWeight: FontWeight.w500,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}