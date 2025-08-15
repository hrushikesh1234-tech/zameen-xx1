import 'package:flutter/material.dart';

class FilterSheet extends StatefulWidget {
  final Map<String, dynamic> currentFilters;
  final Function(Map<String, dynamic>) onApplyFilters;
  final VoidCallback onReset;

  const FilterSheet({
    super.key,
    required this.currentFilters,
    required this.onApplyFilters,
    required this.onReset,
  });

  @override
  State<FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<FilterSheet> {
  late Map<String, dynamic> _filters;
  final _formKey = GlobalKey<FormState>();
  final _locationController = TextEditingController();
  final _minAreaController = TextEditingController();
  final _maxAreaController = TextEditingController();
  final _minPriceController = TextEditingController();
  final _maxPriceController = TextEditingController();

  // Filter options
  final List<String> _zoneTypes = [
    'Residential',
    'Commercial',
    'Industrial',
    'Agricultural',
    'NA',
    'Green Zone',
    'Red Zone',
  ];

  final List<String> _roadAccessTypes = [
    'Paved Road',
    'Gravel Road',
    'Kuccha Road',
    'Highway Facing',
    'Main Road',
  ];

  @override
  void initState() {
    super.initState();
    _filters = Map.from(widget.currentFilters);
    _initializeControllers();
  }

  void _initializeControllers() {
    _locationController.text = _filters['location'] ?? '';
    _minAreaController.text = _filters['minArea']?.toString() ?? '';
    _maxAreaController.text = _filters['maxArea']?.toString() ?? '';
    _minPriceController.text = _filters['minPrice']?.toString() ?? '';
    _maxPriceController.text = _filters['maxPrice']?.toString() ?? '';
  }

  @override
  void dispose() {
    _locationController.dispose();
    _minAreaController.dispose();
    _maxAreaController.dispose();
    _minPriceController.dispose();
    _maxPriceController.dispose();
    super.dispose();
  }

  void _applyFilters() {
    if (_formKey.currentState?.validate() ?? false) {
      // Update filters from form fields
      _filters['location'] = _locationController.text.trim().isNotEmpty 
          ? _locationController.text.trim() 
          : null;
          
      _filters['minArea'] = _minAreaController.text.trim().isNotEmpty 
          ? double.tryParse(_minAreaController.text.trim()) 
          : null;
          
      _filters['maxArea'] = _maxAreaController.text.trim().isNotEmpty 
          ? double.tryParse(_maxAreaController.text.trim()) 
          : null;
          
      _filters['minPrice'] = _minPriceController.text.trim().isNotEmpty 
          ? double.tryParse(_minPriceController.text.trim()) 
          : null;
          
      _filters['maxPrice'] = _maxPriceController.text.trim().isNotEmpty 
          ? double.tryParse(_maxPriceController.text.trim()) 
          : null;

      // Remove null values
      _filters.removeWhere((key, value) => value == null);
      
      widget.onApplyFilters(_filters);
      Navigator.pop(context);
    }
  }

  void _resetFilters() {
    setState(() {
      _filters.clear();
      _locationController.clear();
      _minAreaController.clear();
      _maxAreaController.clear();
      _minPriceController.clear();
      _maxPriceController.clear();
    });
    widget.onReset();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Filter Properties',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            
            const Divider(),
            
            // Filter Content
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Location
                    _buildSectionHeader('Location'),
                    TextFormField(
                      controller: _locationController,
                      decoration: const InputDecoration(
                        hintText: 'Enter location (city, area, landmark)',
                        prefixIcon: Icon(Icons.location_on_outlined),
                      ),
                    ),
                    
                    // Zone Type
                    _buildSectionHeader('Zone Type'),
                    Wrap(
                      spacing: 8,
                      children: _zoneTypes.map((type) {
                        final isSelected = _filters['zoneTypes']?.contains(type) ?? false;
                        return FilterChip(
                          label: Text(type),
                          selected: isSelected,
                          onSelected: (selected) {
                            setState(() {
                              _filters['zoneTypes'] ??= [];
                              if (selected) {
                                (_filters['zoneTypes'] as List).add(type);
                              } else {
                                (_filters['zoneTypes'] as List).remove(type);
                              }
                            });
                          },
                        );
                      }).toList(),
                    ),
                    
                    // Road Access
                    _buildSectionHeader('Road Access'),
                    Wrap(
                      spacing: 8,
                      children: _roadAccessTypes.map((type) {
                        final isSelected = _filters['roadAccess']?.contains(type) ?? false;
                        return FilterChip(
                          label: Text(type),
                          selected: isSelected,
                          onSelected: (selected) {
                            setState(() {
                              _filters['roadAccess'] ??= [];
                              if (selected) {
                                (_filters['roadAccess'] as List).add(type);
                              } else {
                                (_filters['roadAccess'] as List).remove(type);
                              }
                            });
                          },
                        );
                      }).toList(),
                    ),
                    
                    // Area Range
                    _buildSectionHeader('Area (sq.ft)'),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _minAreaController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Min',
                              hintText: 'Min area',
                            ),
                            validator: (value) {
                              if (value?.isNotEmpty == true && 
                                  double.tryParse(value!) == null) {
                                return 'Enter valid number';
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: TextFormField(
                            controller: _maxAreaController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Max',
                              hintText: 'Max area',
                            ),
                            validator: (value) {
                              if (value?.isNotEmpty == true && 
                                  double.tryParse(value!) == null) {
                                return 'Enter valid number';
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                    
                    // Price Range
                    _buildSectionHeader('Price (₹)'),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _minPriceController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Min',
                              hintText: 'Min price',
                              prefixText: '₹',
                            ),
                            validator: (value) {
                              if (value?.isNotEmpty == true && 
                                  double.tryParse(value!) == null) {
                                return 'Enter valid number';
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: TextFormField(
                            controller: _maxPriceController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Max',
                              hintText: 'Max price',
                              prefixText: '₹',
                            ),
                            validator: (value) {
                              if (value?.isNotEmpty == true && 
                                  double.tryParse(value!) == null) {
                                return 'Enter valid number';
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                    
                    // NA Status
                    _buildSectionHeader('NA Status'),
                    Wrap(
                      spacing: 8,
                      children: ['NA', 'Non-NA', 'Applied', 'In Process'].map((status) {
                        final isSelected = _filters['naStatus']?.contains(status) ?? false;
                        return FilterChip(
                          label: Text(status),
                          selected: isSelected,
                          onSelected: (selected) {
                            setState(() {
                              _filters['naStatus'] ??= [];
                              if (selected) {
                                (_filters['naStatus'] as List).add(status);
                              } else {
                                (_filters['naStatus'] as List).remove(status);
                              }
                            });
                          },
                        );
                      }).toList(),
                    ),
                    
                    // Litigation Status
                    _buildSectionHeader('Litigation Status'),
                    Wrap(
                      spacing: 8,
                      children: [
                        _buildStatusChip('No Litigation'),
                        _buildStatusChip('Litigation Free'),
                        _buildStatusChip('Under Litigation'),
                        _buildStatusChip('Settled'),
                      ],
                    ),
                    
                    // Documents Available
                    _buildSectionHeader('Documents Available'),
                    Wrap(
                      spacing: 8,
                      children: [
                        _buildDocumentChip('7/12'),
                        _buildDocumentChip('NA Order'),
                        _buildDocumentChip('City Survey'),
                        _buildDocumentChip('Ferfar'),
                        _buildDocumentChip('Title Deed'),
                        _buildDocumentChip('Conversion'),
                      ],
                    ),
                    
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
            
            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _resetFilters,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Reset'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _applyFilters,
                    icon: const Icon(Icons.filter_alt),
                    label: const Text('Apply Filters'),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
  
  Widget _buildStatusChip(String status) {
    final isSelected = _filters['litigationStatus']?.contains(status) ?? false;
    return FilterChip(
      label: Text(status),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          _filters['litigationStatus'] ??= [];
          if (selected) {
            (_filters['litigationStatus'] as List).add(status);
          } else {
            (_filters['litigationStatus'] as List).remove(status);
          }
        });
      },
    );
  }
  
  Widget _buildDocumentChip(String docType) {
    final isSelected = _filters['documents']?.contains(docType) ?? false;
    return FilterChip(
      label: Text(docType),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          _filters['documents'] ??= [];
          if (selected) {
            (_filters['documents'] as List).add(docType);
          } else {
            (_filters['documents'] as List).remove(docType);
          }
        });
      },
    );
  }
}
