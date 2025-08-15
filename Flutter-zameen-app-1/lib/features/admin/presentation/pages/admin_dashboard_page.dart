import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:zameenx/core/theme/app_colors.dart';
import 'package:zameenx/features/admin/presentation/widgets/admin_drawer.dart';
import 'package:zameenx/features/admin/presentation/widgets/stats_card.dart';

class AdminDashboardPage extends StatefulWidget {
  const AdminDashboardPage({super.key});

  @override
  State<AdminDashboardPage> createState() => _AdminDashboardPageState();
}

class _AdminDashboardPageState extends State<AdminDashboardPage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      drawer: const AdminDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Overview',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            // Stats Cards
            GridView.count(
              shrinkWrap: true,
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.5,
              children: [
                StatsCard(
                  title: 'Total Properties',
                  value: '245',
                  icon: Icons.apartment,
                  color: Colors.blue,
                  onTap: () => context.go('/admin/properties'),
                ),
                StatsCard(
                  title: 'Active Agents',
                  value: '42',
                  icon: Icons.people,
                  color: Colors.green,
                  onTap: () => context.go('/admin/agents'),
                ),
                StatsCard(
                  title: 'New Enquiries',
                  value: '18',
                  icon: Icons.email,
                  color: Colors.orange,
                  onTap: () => context.go('/admin/enquiries'),
                ),
                StatsCard(
                  title: 'Total Views',
                  value: '1.2K',
                  icon: Icons.remove_red_eye,
                  color: Colors.purple,
                  onTap: () {},
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Recent Activities
            const Text(
              'Recent Activities',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: 5,
                itemBuilder: (context, index) {
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    child: ListTile(
                      leading: const Icon(Icons.notifications_none),
                      title: Text('New property added by Agent ${index + 1}'),
                      subtitle: Text('${5 - index} hours ago'),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
