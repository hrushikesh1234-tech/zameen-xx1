import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class PropertyCard extends StatelessWidget {
  final String title;
  final String location;
  final double size; // in square feet
  final double price;
  final String status;
  final List<String> imageUrls;
  final List<String> documents; // List of document types available
  final List<String> tags; // List of tags like ["Agriculture", "NA", "Litigation"]
  final VoidCallback onTap;
  final bool showDocumentIcons;
  final bool showTags;

  const PropertyCard({
    super.key,
    required this.title,
    required this.location,
    required this.size,
    required this.price,
    required this.status,
    required this.imageUrls,
    this.documents = const [],
    this.tags = const [],
    this.showDocumentIcons = true,
    this.showTags = true,
    required this.onTap,
  });

  // Get status color based on status
  Color get _statusColor {
    switch (status.toLowerCase()) {
      case 'active':
        return Colors.green;
      case 'sold':
        return Colors.red;
      case 'on hold':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  // Format price with commas and currency
  String _formatPrice(double value) {
    return '₹${value.toStringAsFixed(0).replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]},',
    )}';
  }

  // Format size in square feet or acres
  String _formatSize(double sqft) {
    if (sqft > 43560) { // More than 1 acre
      return '${(sqft / 43560).toStringAsFixed(2)} acres';
    }
    return '${sqft.toStringAsFixed(0)} sq.ft';
  }

  // Get icon for document type
  IconData _getDocumentIcon(String docType) {
    switch (docType.toLowerCase()) {
      case '7/12':
        return Icons.description;
      case 'ferfar':
        return Icons.assignment;
      case 'na':
        return Icons.assignment_turned_in;
      case 'court cases':
        return Icons.gavel;
      default:
        return Icons.insert_drive_file;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Gallery
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              child: Stack(
                children: [
                  // Main image (first image in the list)
                  CachedNetworkImage(
                    imageUrl: imageUrls.isNotEmpty ? imageUrls.first : '',
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      height: 180,
                      color: Colors.grey[200],
                      child: const Center(
                        child: CircularProgressIndicator(),
                      ),
                    ),
                    errorWidget: (context, url, error) => Container(
                      height: 180,
                      color: Colors.grey[200],
                      child: const Icon(
                        Icons.landscape,
                        size: 50,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                  
                  // Image counter if multiple images
                  if (imageUrls.length > 1)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '+${imageUrls.length - 1}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  
                  // Status Badge
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: _statusColor,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Text(
                        status.toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            // Content
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title and Price
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        _formatPrice(price),
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 8),
                  
                  // Location
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 16,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          location,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 8),
                  
                  // Size and Document Icons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Size
                      Row(
                        children: [
                          Icon(
                            Icons.square_foot,
                            size: 16,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            _formatSize(size),
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                      
                      // Document Icons
                      if (showDocumentIcons && documents.isNotEmpty)
                        Row(
                          children: documents.take(3).map((doc) => Padding(
                            padding: const EdgeInsets.only(left: 4),
                            child: Tooltip(
                              message: doc,
                              child: Icon(
                                _getDocumentIcon(doc),
                                size: 16,
                                color: theme.colorScheme.primary,
                              ),
                            ),
                          )).toList(),
                        ),
                    ],
                  ),
                  
                  // Tags
                  if (showTags && tags.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: tags.map((tag) => Chip(
                        label: Text(
                          tag,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: theme.colorScheme.onSecondaryContainer,
                          ),
                        ),
                        backgroundColor: theme.colorScheme.secondaryContainer,
                        visualDensity: VisualDensity.compact,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        padding: EdgeInsets.zero,
                        labelPadding: const EdgeInsets.symmetric(horizontal: 8),
                      )).toList(),
                    ),
                  ],
                ],
              ),
            ),
            
            // Action Buttons
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: onTap,
                      icon: const Icon(Icons.remove_red_eye, size: 16),
                      label: const Text('View'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        side: BorderSide(color: theme.colorScheme.outline),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () {
                        // Mark as sold/on-hold action
                        // This would trigger a dialog or bottom sheet
                      },
                      icon: const Icon(Icons.check_circle_outline, size: 16),
                      label: const Text('Mark Sold'),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        backgroundColor: theme.colorScheme.primary,
                        foregroundColor: theme.colorScheme.onPrimary,
                      ),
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

// Example usage in a list:
/*
ListView.builder(
  itemCount: properties.length,
  itemBuilder: (context, index) {
    final property = properties[index];
    return PropertyCard(
      title: property.title,
      location: property.location,
      size: property.size,
      price: property.price,
      status: property.status,
      imageUrls: property.imageUrls,
      documents: property.documents, // e.g., ['7/12', 'NA', 'Court Cases']
      tags: property.tags, // e.g., ['Agriculture', 'NA', 'Litigation']
      onTap: () {
        // Navigate to property details
        context.go('/property/${property.id}');
      },
    );
  },
)
*/
