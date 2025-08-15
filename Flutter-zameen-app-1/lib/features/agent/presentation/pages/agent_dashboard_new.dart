import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../widgets/property_card_new.dart';
import 'add_property_page.dart';

class AgentDashboardPage extends StatefulWidget {
  const AgentDashboardPage({super.key});

  @override
  State<AgentDashboardPage> createState() => _AgentDashboardPageState();
}

class _AgentDashboardPageState extends State<AgentDashboardPage> {
  int _selectedIndex = 0;
  final List<Map<String, dynamic>> _properties = [
    {
      'id': '1',
      'title': 'Agricultural Land - 2 Acres',
      'location': 'Nashik, Maharashtra',
      'size': 87120, // 2 acres in sq.ft
      'price': 5000000,
      'status': 'Active',
      'imageUrls': [
        'https://images.unsplash.com/photo-1500382017468-9049fed747ef?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1932&q=80',
      ],
      'documents': ['7/12', 'NA', 'Court Cases'],
      'tags': ['Agriculture', 'NA', 'Litigation'],
    },
    {
      'id': '2',
      'title': 'Residential Plot - 5000 sq.ft',
      'location': 'Pune, Maharashtra',
      'size': 5000,
      'price': 7500000,
      'status': 'Active',
      'imageUrls': [
        'https://images.unsplash.com/photo-1600585152220-90363fe7e115?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80',
      ],
      'documents': ['7/12', 'NA'],
      'tags': ['Residential', 'NA', 'Corner Plot'],
    },
    {
      'id': '3',
      'title': 'Farm Land - 5 Acres',
      'location': 'Ahmednagar, Maharashtra',
      'size': 217800, // 5 acres in sq.ft
      'price': 10000000,
      'status': 'On Hold',
      'imageUrls': [
        'https://images.unsplash.com/photo-1500382017468-9049fed747ef?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1932&q=80',
      ],
      'documents': ['7/12', 'Ferfar'],
      'tags': ['Agriculture', 'Fertile Land', 'Water Source'],
    },
  ];

  // Method to handle add property action
  void _handleAddProperty() {
    print('Add Property button pressed');
    try {
      print('Navigating to test page...');
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => Scaffold(
            appBar: AppBar(title: const Text('Test Page')),
            body: const Center(child: Text('If you can see this, navigation is working!')),
          ),
        ),
      ).then((_) {
        print('Returned from test page');
      }).catchError((error) {
        print('Error navigating to test page: $error');
      });
    } catch (e) {
      print('Exception in _handleAddProperty: $e');
      // Show an error message to the user
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Agent Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_home_work_outlined),
            onPressed: _handleAddProperty,
            tooltip: 'Add Property',
          ),
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              // Navigate to notifications
              context.go('/notifications');
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // Navigate to login page
              context.go('/login');
            },
            tooltip: 'Logout',
          ),
        ],
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          // Dashboard Tab
          _buildDashboardTab(),
          
          // Properties Tab
          _buildPropertiesTab(),
          
          // Enquiries Tab
          _buildEnquiriesTab(),
          
          // Profile Tab
          _buildProfileTab(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        selectedItemColor: Theme.of(context).colorScheme.primary,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.home_work),
            label: 'Properties',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.message),
            label: 'Enquiries',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
      floatingActionButton: _selectedIndex == 1
          ? FloatingActionButton.extended(
              onPressed: _handleAddProperty,
              icon: const Icon(Icons.add),
              label: const Text('Add Property'),
            )
          : null,
    );
  }

  Widget _buildDashboardTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Welcome Card
          Card(
            elevation: 0,
            color: Theme.of(context).colorScheme.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome back, Agent!',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.onPrimaryContainer,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'You have 3 active listings and 5 new enquiries',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onPrimaryContainer.withOpacity(0.8),
                        ),
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Quick Stats
          const Text(
            'Quick Stats',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.5,
            children: [
              _buildStatCard(
                'Total Properties',
                '8',
                Icons.home_work,
                Colors.blue,
              ),
              _buildStatCard(
                'Active Listings',
                '3',
                Icons.visibility,
                Colors.green,
              ),
              _buildStatCard(
                'Enquiries',
                '5',
                Icons.message,
                Colors.orange,
              ),
              _buildStatCard(
                'Sold',
                '2',
                Icons.check_circle,
                Colors.purple,
              ),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Recent Properties
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Recent Properties',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () {
                  setState(() => _selectedIndex = 1);
                },
                child: const Text('View All'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _properties.length > 2 ? 2 : _properties.length,
            itemBuilder: (context, index) {
              final property = _properties[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: PropertyCard(
                  title: property['title'],
                  location: property['location'],
                  size: property['size'].toDouble(),
                  price: property['price'].toDouble(),
                  status: property['status'],
                  imageUrls: List<String>.from(property['imageUrls']),
                  documents: List<String>.from(property['documents']),
                  tags: List<String>.from(property['tags']),
                  onTap: () {
                    // Navigate to property details using GoRouter
                    context.go('/property-details/${property['id']}');
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildPropertiesTab() {
    return _properties.isEmpty
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.home_work_outlined,
                  size: 64,
                  color: Colors.grey[400],
                ),
                const SizedBox(height: 16),
                Text(
                  'No Properties Added Yet',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Add your first property to get started',
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: () {
                    // Navigate to add property
                    context.go('/add-property');
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('Add Property'),
                ),
              ],
            ),
          )
        : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _properties.length,
            itemBuilder: (context, index) {
              final property = _properties[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: PropertyCard(
                  title: property['title'],
                  location: property['location'],
                  size: property['size'].toDouble(),
                  price: property['price'].toDouble(),
                  status: property['status'],
                  imageUrls: List<String>.from(property['imageUrls']),
                  documents: List<String>.from(property['documents']),
                  tags: List<String>.from(property['tags']),
                  onTap: () {
                    // Navigate to property details using GoRouter
                    context.go('/property-details/${property['id']}');
                  },
                ),
              );
            },
          );
  }

  Widget _buildEnquiriesTab() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.message_outlined,
            size: 64,
            color: Colors.grey,
          ),
          SizedBox(height: 16),
          Text(
            'No Enquiries Yet',
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Enquiries from buyers will appear here',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileTab() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 48,
            child: Icon(Icons.person, size: 48),
          ),
          SizedBox(height: 16),
          Text(
            'Agent Name',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            'agent@example.com',
            style: TextStyle(color: Colors.grey),
          ),
          SizedBox(height: 24),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text('Settings'),
            trailing: Icon(Icons.chevron_right),
          ),
          ListTile(
            leading: Icon(Icons.help_outline),
            title: Text('Help & Support'),
            trailing: Icon(Icons.chevron_right),
          ),
          ListTile(
            leading: Icon(Icons.logout, color: Colors.red),
            title: Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: color, size: 20),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
