import 'package:flutter/material.dart';
import 'package:zameenx/features/buyer/presentation/widgets/enquiry_form.dart';

class PropertyDetailPage extends StatefulWidget {
  final Map<String, dynamic> property;

  const PropertyDetailPage({
    super.key,
    required this.property,
  });

  @override
  State<PropertyDetailPage> createState() => _PropertyDetailPageState();
}

class _PropertyDetailPageState extends State<PropertyDetailPage> {
  late Map<String, dynamic> property;
  
  @override
  void initState() {
    super.initState();
    property = widget.property;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;
    
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App Bar with back button and property image
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                property['title'] ?? 'Property Details',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // Property image
                  property['imageUrls'] != null && property['imageUrls'].isNotEmpty
                      ? Image.network(
                          property['imageUrls'][0],
                          fit: BoxFit.cover,
                        )
                      : Image.asset(
                          'assets/placeholder_property.jpg',
                          fit: BoxFit.cover,
                        ),
                  // Gradient overlay
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black26],
                        stops: [0.7, 1.0],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            leading: IconButton(
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.arrow_back, color: Colors.white),
              ),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          
          // Property details
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Price and basic info
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '₹${property['price']?.toStringAsFixed(2) ?? '0'}',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: theme.primaryColor,
                        ),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.location_on_outlined, size: 16),
                          const SizedBox(width: 4),
                          Text(property['location'] ?? ''),
                        ],
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Features grid
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 4,
                    childAspectRatio: 1.5,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    children: [
                      _buildFeatureItem(
                        context,
                        icon: Icons.aspect_ratio,
                        label: '${property['size']?.toStringAsFixed(0) ?? '0'} sq.ft',
                      ),
                      _buildFeatureItem(
                        context,
                        icon: Icons.grid_view,
                        label: '${property['dimensions'] ?? 'N/A'}',
                      ),
                      _buildFeatureItem(
                        context,
                        icon: Icons.landscape,
                        label: property['zoneType'] ?? 'N/A',
                      ),
                      _buildFeatureItem(
                        context,
                        icon: Icons.directions_car_outlined,
                        label: property['roadAccess'] ?? 'N/A',
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Description
                  Text(
                    'Description',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    property['description'] ?? 'No description available.',
                    style: theme.textTheme.bodyMedium,
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Documents
                  if (property['documents'] != null && property['documents'].isNotEmpty) ...[
                    Text(
                      'Documents',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: (property['documents'] as List).map<Widget>((doc) {
                        return Chip(
                          label: Text(doc['name'] ?? 'Document'),
                          avatar: const Icon(Icons.description_outlined, size: 16),
                          backgroundColor: theme.colorScheme.surfaceVariant,
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 24),
                  ],
                  
                  // Location Map (placeholder)
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceVariant,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Center(child: Text('Map View')),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Tags
                  if (property['tags'] != null && property['tags'].isNotEmpty) ...[
                    Text(
                      'Features',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: (property['tags'] as List).map<Widget>((tag) {
                        return Chip(
                          label: Text(tag),
                          backgroundColor: theme.colorScheme.surfaceVariant,
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 24),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
      
      // Fixed bottom button
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: theme.scaffoldBackgroundColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: FilledButton.icon(
          onPressed: () {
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
          icon: const Icon(Icons.email_outlined),
          label: const Text('Enquire Now'),
          style: FilledButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
          ),
        ),
      ),
    );
  }
  
  Widget _buildFeatureItem(BuildContext context, {required IconData icon, required String label}) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceVariant,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 20),
          const SizedBox(height: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
