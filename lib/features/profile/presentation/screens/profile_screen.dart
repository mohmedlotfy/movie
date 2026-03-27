import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/routes/app_router.dart';

// Simple local storage for watch list & history (in-memory for now)
class UserData {
  static String name = 'Mohamed Lotfy';
  static String phone = '01200000000';
  static int avatarIndex = 0;
  static List<String> watchList = [];
  static List<String> history = [];
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Avatar emoji list
  final List<String> avatarEmojis = ['🧑', '🧔', '👩', '👱', '🧓', '🧕', '👮', '🕵️'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text('Profile', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 24),

            // Avatar
            Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF2A2A2A),
                border: Border.all(color: AppColors.secondaryYellow, width: 2.5),
              ),
              child: Center(
                child: Text(avatarEmojis[UserData.avatarIndex], style: const TextStyle(fontSize: 42)),
              ),
            ),
            const SizedBox(height: 12),

            Text(UserData.name, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),

            // Stats
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildStat('${UserData.watchList.length}', 'Wish List'),
                const SizedBox(width: 40),
                _buildStat('${UserData.history.length}', 'History'),
              ],
            ),
            const SizedBox(height: 20),

            // Buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {
                        await Navigator.pushNamed(context, AppRouter.editProfile);
                        setState(() {}); // refresh after edit
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.secondaryYellow,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: const Text('Edit Profile', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.pushReplacementNamed(context, AppRouter.onboarding);
                      },
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.redAccent),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      icon: const Icon(Icons.exit_to_app, color: Colors.redAccent, size: 18),
                      label: const Text('Exit', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Tabs
            Container(
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: Colors.white12)),
              ),
              child: TabBar(
                controller: _tabController,
                indicatorColor: AppColors.secondaryYellow,
                labelColor: AppColors.secondaryYellow,
                unselectedLabelColor: Colors.white38,
                tabs: const [
                  Tab(icon: Icon(Icons.list_alt_rounded), text: 'Watch List'),
                  Tab(icon: Icon(Icons.history_rounded), text: 'History'),
                ],
              ),
            ),

            // Tab Content
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildEmptyState('Your watch list is empty', Icons.bookmark_border_rounded),
                  _buildEmptyState('No watch history yet', Icons.history_rounded),
                ],
              ),
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _buildStat(String value, String label) {
    return Column(
      children: [
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(color: Colors.white54, fontSize: 13)),
      ],
    );
  }

  Widget _buildEmptyState(String message, IconData icon) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: AppColors.secondaryYellow.withOpacity(0.6), size: 70),
          const SizedBox(height: 12),
          Text(message, style: const TextStyle(color: Colors.white38, fontSize: 15)),
        ],
      ),
    );
  }
}
