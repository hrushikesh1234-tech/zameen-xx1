import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PropertyDetailsPage extends StatelessWidget {
  final Map<String, dynamic> property;

  const PropertyDetailsPage({
    Key? key,
    required this.property,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Safely extract properties with defaults
    final String title = property['title']?.toString() ?? 'Property Title';
    final String price = property['price']?.toString() ?? '0';
    final String location = property['location']?.toString() ?? 'Location not available';
    final String description = property['description']?.toString() ?? 'No description available';
    final String size = property['size']?.toString() ?? '0';
    final String sizeUnit = property['sizeUnit']?.toString() ?? 'sq.ft';
    final String propertyType = property['type']?.toString() ?? 'Unknown';
    final String listedDate = property['listedDate']?.toString() ?? 'N/A';
    
    // Handle image URLs
    List<String> imageUrls = [];
    if (property['imageUrls'] is List) {
      imageUrls = List<String>.from(
        (property['imageUrls'] as List).map((e) => e.toString())
      );
    }
    if (imageUrls.isEmpty) {
      imageUrls.add('https://via.placeholder.com/800x500?text=No+Image+Available');
    }

    // Handle documents
    List<Map<String, String>> documents = [];
    if (property['documents'] is List) {
      documents = (property['documents'] as List).map((doc) {
        if (doc is Map) {
          return {
            'name': doc['name']?.toString() ?? doc['documentName']?.toString() ?? 'Document',
            'type': doc['type']?.toString() ?? doc['documentType']?.toString() ?? 'Document',
          };
        }
        return {'name': doc.toString(), 'type': 'Document'};
      }).toList();
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Property Details'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            // Use pop() to navigate back in the navigation stack
            if (context.canPop()) {
              context.pop();
            } else {
              // Fallback to home if there's nowhere to pop to
              context.go('/agent-dashboard');
            }
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Gallery
            SizedBox(
              height: 250,
              child: PageView.builder(
                itemCount: imageUrls.length,
                itemBuilder: (context, index) {
                  return Image.network(
                    imageUrls[index],
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => 
                        const Icon(Icons.error, size: 100),
                  );
                },
              ),
            ),
            
            // Property Info
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title and Price
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                      Text(
                        '₹$price',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: Theme.of(context).primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 8),
                  
                  // Location
                  Row(
                    children: [
                      const Icon(Icons.location_on, size: 16, color: Colors.grey),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          location,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                  
                  const Divider(height: 32),
                  
                  // Details
                  _buildDetailRow('Size', '$size $sizeUnit'),
                  _buildDetailRow('Type', propertyType),
                  _buildDetailRow('Listed On', listedDate),
                  
                  const Divider(height: 32),
                  
                  // Description
                  Text(
                    'Description',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(description),
                  
                  // Documents
                  if (documents.isNotEmpty) ...[
                    const SizedBox(height: 24),
                    Text(
                      'Documents',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    ...documents.map((doc) => ListTile(
                      leading: const Icon(Icons.picture_as_pdf),
                      title: Text(doc['name'] ?? 'Document'),
                      subtitle: Text(doc['type'] ?? 'Document'),
                      trailing: IconButton(
                        icon: const Icon(Icons.download),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Downloading document...')),
                          );
                        },
                      ),
                    )).toList(),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {
                  // TODO: Implement edit
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Edit property')),
                  );
                },
                icon: const Icon(Icons.edit),
                label: const Text('Edit'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {
                  // TODO: Implement delete
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Delete property')),
                  );
                },
                icon: const Icon(Icons.delete, color: Colors.red),
                label: const Text('Delete', style: TextStyle(color: Colors.red)),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.red[50],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
          Text(value),
        ],
      ),
    );
  }
}
