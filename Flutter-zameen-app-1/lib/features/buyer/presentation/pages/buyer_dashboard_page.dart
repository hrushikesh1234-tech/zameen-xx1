import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zameenx/features/buyer/presentation/pages/property_detail_page.dart';
import 'package:zameenx/features/buyer/presentation/widgets/enquiry_form.dart';
import 'package:zameenx/features/buyer/presentation/widgets/filter_sheet.dart';
import 'package:zameenx/features/buyer/presentation/widgets/property_card.dart';

class BuyerDashboardPage extends ConsumerStatefulWidget {
  const BuyerDashboardPage({super.key});

  @override
  ConsumerState<BuyerDashboardPage> createState() => _BuyerDashboardPageState();
}

// Bottom navigation items
enum _BottomNavItem { explore, saved, enquiries, profile }

class _BuyerDashboardPageState extends ConsumerState<BuyerDashboardPage> {
  // Bottom navigation
  _BottomNavItem _selectedNavItem = _BottomNavItem.explore;
  
  // Page controller for bottom navigation
  final PageController _pageController = PageController(initialPage: 0);
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _isGridView = false;
  Map<String, dynamic> _filters = {};
  bool _isLoading = false;
  int _currentPage = 1;
  final int _itemsPerPage = 10;
  bool _hasMore = true;

  // Sample data - in a real app, this would come from an API
  final List<Map<String, dynamic>> _sampleProperties = [
    {
      'id': 'PROP001',
      'title': 'Premium Agricultural Land - 2 Acres',
      'location': 'Lonavala, Maharashtra',
      'size': 87120, // 2 acres in sq.ft
      'price': 7500000,
      'status': 'Available',
      'zoneType': 'Agricultural',
      'roadAccess': 'Paved Road',
      'naStatus': 'NA',
      'litigationStatus': 'No Litigation',
      'documents': ['7/12', 'NA Order'],
      'tags': ['Agriculture', 'NA', 'Fertile'],
      'imageUrls': [
        'https://images.unsplash.com/photo-1500382017468-9049fed747ef?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1932&q=80',
      ],
    },
    {
      'id': 'PROP002',
      'title': 'Residential Plot - 5000 sq.ft',
      'location': 'Pune, Maharashtra',
      'size': 5000,
      'price': 12500000,
      'status': 'Available',
      'zoneType': 'Residential',
      'roadAccess': 'Main Road',
      'naStatus': 'NA',
      'litigationStatus': 'No Litigation',
      'documents': ['7/12', 'NA Order', 'City Survey'],
      'tags': ['Residential', 'Corner Plot', 'East Facing'],
      'imageUrls': [
        'https://images.unsplash.com/photo-1600585152220-90363fe7e115?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80',
      ],
    },
    // Add more sample properties as needed
  ];

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    // Initial data load
    _loadMoreData();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= 
        _scrollController.position.maxScrollExtent * 0.8) {
      _loadMoreData();
    }
  }

  Future<void> _loadMoreData() async {
    if (_isLoading || !_hasMore) return;

    setState(() => _isLoading = true);

    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));
      
      setState(() {
        _currentPage++;
        // In a real app, you would append new data from the API
        // For now, we'll just simulate the end of the list after page 3
        _hasMore = _currentPage < 3;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading more properties: $e')),
        );
      }
    }
  }

  void _showFilters() async {
    final filters = await showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,
      builder: (context) => FilterSheet(
        currentFilters: _filters,
        onApplyFilters: (filters) => filters,
        onReset: () {},
      ),
    );

    if (filters != null) {
      setState(() {
        _filters = filters;
        _currentPage = 1;
        _hasMore = true;
        // In a real app, you would reset your data and reload from API
      });
    }
  }

  void _showEnquiryForm(String propertyId, String propertyTitle) {
    showDialog(
      context: context,
      builder: (context) => EnquiryForm(
        propertyId: propertyId,
        propertyTitle: propertyTitle,
        onEnquirySubmitted: () {
          // In a real app, you might want to refresh the property list
          // or show a success message
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Your enquiry has been submitted successfully!'),
                backgroundColor: Colors.green,
              ),
            );
          }
        },
      ),
    );
  }

  Widget _buildPropertyCard(Map<String, dynamic> property) {
    return BuyerPropertyCard(
      id: property['id'] ?? '',
      title: property['title'] ?? 'Untitled Property',
      location: property['location'] ?? 'Location not specified',
      size: (property['size'] ?? 0.0).toDouble(),
      price: (property['price'] ?? 0.0).toDouble(),
      status: property['status'] ?? 'Available',
      imageUrls: List<String>.from(property['imageUrls'] ?? []),
      documents: List<String>.from(property['documents'] ?? []),
      tags: List<String>.from(property['tags'] ?? []),
      onViewDetails: () {
        // Navigate to property detail page
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PropertyDetailPage(property: property),
          ),
        );
      },
      onSendEnquiry: () {
        showDialog(
          context: context,
          builder: (context) => EnquiryForm(
            propertyId: property['id'] ?? '',
            propertyTitle: property['title'] ?? 'Property',
            onEnquirySubmitted: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Enquiry submitted successfully!'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            onCancel: () => Navigator.pop(context),
          ),
        );
      },
      showEnquiryButton: true,
    );
  }

  // Handle navigation item tap
  void _onItemTapped(int index) {
    setState(() {
      _selectedNavItem = _BottomNavItem.values[index];
    });
    _pageController.jumpToPage(index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _BottomNavItem.values.indexOf(_selectedNavItem),
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.explore_outlined),
            activeIcon: Icon(Icons.explore),
            label: 'Explore',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark_border),
            activeIcon: Icon(Icons.bookmark),
            label: 'Saved',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.email_outlined),
            activeIcon: Icon(Icons.email),
            label: 'Enquiries',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          // Explore Tab
          _buildExploreTab(),
          // Saved Tab
          _buildPlaceholderTab('Saved Properties'),
          // Enquiries Tab
          _buildPlaceholderTab('Your Enquiries'),
          // Profile Tab
          _buildPlaceholderTab('Your Profile'),
        ],
      ),
    );
  }
  
  Widget _buildPlaceholderTab(String title) {
    return Center(
      child: Text(
        title,
        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
    );
  }
  
  Widget _buildExploreTab() {
    final theme = Theme.of(context);
    final filteredProperties = _applyFilters(_sampleProperties);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Find Your Perfect Land'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              // Navigate to notifications
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // Navigate to login page using GoRouter
              final router = GoRouter.of(context);
              router.go('/login');
            },
            tooltip: 'Logout',
          ),
        ],
      ),
      body: Column(
        children: [
          // Search and Filter Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                // Search Field
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Search by location, area, or tag...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                    onChanged: (value) {
                      // In a real app, you would debounce this and fetch new results
                      setState(() {});
                    },
                  ),
                ),
                const SizedBox(width: 8),
                // Filter Button
                IconButton.filled(
                  onPressed: _showFilters,
                  icon: const Icon(Icons.filter_alt_outlined),
                  style: IconButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.all(16),
                  ),
                ),
              ],
            ),
          ),

          // View Toggle and Sort
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Sort Dropdown
                DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: 'recent',
                    items: const [
                      DropdownMenuItem(
                        value: 'recent',
                        child: Text('Most Recent'),
                      ),
                      DropdownMenuItem(
                        value: 'price_low',
                        child: Text('Price: Low to High'),
                      ),
                      DropdownMenuItem(
                        value: 'price_high',
                        child: Text('Price: High to Low'),
                      ),
                      DropdownMenuItem(
                        value: 'area_low',
                        child: Text('Area: Small to Large'),
                      ),
                      DropdownMenuItem(
                        value: 'area_high',
                        child: Text('Area: Large to Small'),
                      ),
                    ],
                    onChanged: (value) {
                      // Handle sort change
                    },
                  ),
                ),
                // View Toggle
                IconButton(
                  onPressed: () {
                    setState(() {
                      _isGridView = !_isGridView;
                    });
                  },
                  icon: Icon(
                    _isGridView ? Icons.view_list : Icons.grid_view,
                  ),
                  tooltip: _isGridView ? 'List View' : 'Grid View',
                ),
              ],
            ),
          ),

          // Property List
          Expanded(
            child: _isGridView ? _buildGridView(filteredProperties) : _buildListView(filteredProperties),
          ),
        ],
      ),
    );
  }

  Widget _buildListView(List<Map<String, dynamic>> properties) {
    if (properties.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.all(16),
      itemCount: properties.length + (_hasMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index >= properties.length) {
          return _buildLoadingIndicator();
        }
        
        final property = properties[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 16.0),
          child: BuyerPropertyCard(
            id: property['id'],
            title: property['title'],
            location: property['location'],
            size: property['size'].toDouble(),
            price: property['price'].toDouble(),
            status: property['status'],
            imageUrls: List<String>.from(property['imageUrls']),
            documents: List<String>.from(property['documents']),
            tags: List<String>.from(property['tags']),
            onViewDetails: () {
              // Navigate to property details
            },
            onSendEnquiry: () {
              _showEnquiryForm(property['id'], property['title']);
            },
          ),
        );
      },
    );
  }

  Widget _buildGridView(List<Map<String, dynamic>> properties) {
    if (properties.isEmpty) {
      return _buildEmptyState();
    }

    return GridView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.7,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: properties.length + (_hasMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index >= properties.length) {
          return _buildLoadingIndicator();
        }
        
        final property = properties[index];
        return BuyerPropertyCard(
          id: property['id'],
          title: property['title'],
          location: property['location'],
          size: property['size'].toDouble(),
          price: property['price'].toDouble(),
          status: property['status'],
          imageUrls: List<String>.from(property['imageUrls']),
          documents: List<String>.from(property['documents']),
          tags: List<String>.from(property['tags']),
          onViewDetails: () {
            // Navigate to property details
          },
          onSendEnquiry: () {
            _showEnquiryForm(property['id'], property['title']);
          },
        );
      },
    );
  }

  Widget _buildLoadingIndicator() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 16.0),
      child: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off,
            size: 64,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'No properties found',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          const Text(
            'Try adjusting your search or filter criteria',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () {
              // Reset filters
              setState(() {
                _filters = {};
                _searchController.clear();
              });
            },
            icon: const Icon(Icons.refresh),
            label: const Text('Reset Filters'),
          ),
        ],
      ),
    );
  }

  List<Map<String, dynamic>> _applyFilters(List<Map<String, dynamic>> properties) {
    // In a real app, this would be more sophisticated and likely involve
    // API calls with the filter parameters
    return properties.where((property) {
      // Search text filter
      if (_searchController.text.isNotEmpty) {
        final searchLower = _searchController.text.toLowerCase();
        if (!property['title'].toLowerCase().contains(searchLower) &&
            !property['location'].toLowerCase().contains(searchLower) &&
            !property['tags'].any((tag) => tag.toLowerCase().contains(searchLower))) {
          return false;
        }
      }

      // Zone Type filter
      if (_filters['zoneTypes'] != null &&
          _filters['zoneTypes'].isNotEmpty &&
          !_filters['zoneTypes'].contains(property['zoneType'])) {
        return false;
      }

      // Road Access filter
      if (_filters['roadAccess'] != null &&
          _filters['roadAccess'].isNotEmpty &&
          !_filters['roadAccess'].contains(property['roadAccess'])) {
        return false;
      }

      // NA Status filter
      if (_filters['naStatus'] != null &&
          _filters['naStatus'].isNotEmpty &&
          !_filters['naStatus'].contains(property['naStatus'])) {
        return false;
      }

      // Litigation Status filter
      if (_filters['litigationStatus'] != null &&
          _filters['litigationStatus'].isNotEmpty &&
          !_filters['litigationStatus'].contains(property['litigationStatus'])) {
        return false;
      }

      // Documents filter
      if (_filters['documents'] != null &&
          _filters['documents'].isNotEmpty) {
        final requiredDocs = _filters['documents'] as List;
        if (!requiredDocs.every((doc) => property['documents'].contains(doc))) {
          return false;
        }
      }

      // Price range filter
      if ((_filters['minPrice'] != null && property['price'] < _filters['minPrice']) ||
          (_filters['maxPrice'] != null && property['price'] > _filters['maxPrice'])) {
        return false;
      }

      // Area range filter
      if ((_filters['minArea'] != null && property['size'] < _filters['minArea']) ||
          (_filters['maxArea'] != null && property['size'] > _filters['maxArea'])) {
        return false;
      }

      return true;
    }).toList();
  }
}
