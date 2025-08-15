import 'package:cloud_firestore/cloud_firestore.dart';

enum PropertyStatus { active, sold, onHold, pending }
enum LandType { agriculture, na, litigation, govtZone }
enum RoadAccess { none, kaccha, pucca, highway }

class PropertyModel {
  final String id;
  final String agentId;
  final String title;
  final String description;
  final double size; // in acres
  final double price; // in rupees
  final PropertyLocation location;
  final List<String> images;
  final List<String> videos;
  final List<PropertyDocument> documents;
  final List<LandType> landTypes;
  final RoadAccess roadAccess;
  final PropertyStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Map<String, dynamic>? metadata;

  PropertyModel({
    required this.id,
    required this.agentId,
    required this.title,
    required this.description,
    required this.size,
    required this.price,
    required this.location,
    this.images = const [],
    this.videos = const [],
    this.documents = const [],
    this.landTypes = const [],
    this.roadAccess = RoadAccess.none,
    this.status = PropertyStatus.active,
    required this.createdAt,
    required this.updatedAt,
    this.metadata,
  });

  factory PropertyModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return PropertyModel(
      id: doc.id,
      agentId: data['agentId'] ?? '',
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      size: (data['size'] ?? 0).toDouble(),
      price: (data['price'] ?? 0).toDouble(),
      location: PropertyLocation.fromMap(data['location'] ?? {}),
      images: List<String>.from(data['images'] ?? []),
      videos: List<String>.from(data['videos'] ?? []),
      documents: (data['documents'] as List<dynamic>? ?? [])
          .map((doc) => PropertyDocument.fromMap(doc))
          .toList(),
      landTypes: (data['landTypes'] as List<dynamic>? ?? [])
          .map((type) => LandType.values.firstWhere(
                (e) => e.toString().split('.').last == type,
                orElse: () => LandType.agriculture,
              ))
          .toList(),
      roadAccess: RoadAccess.values.firstWhere(
        (e) => e.toString().split('.').last == data['roadAccess'],
        orElse: () => RoadAccess.none,
      ),
      status: PropertyStatus.values.firstWhere(
        (e) => e.toString().split('.').last == data['status'],
        orElse: () => PropertyStatus.active,
      ),
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: (data['updatedAt'] as Timestamp).toDate(),
      metadata: data['metadata'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'agentId': agentId,
      'title': title,
      'description': description,
      'size': size,
      'price': price,
      'location': location.toMap(),
      'images': images,
      'videos': videos,
      'documents': documents.map((doc) => doc.toMap()).toList(),
      'landTypes': landTypes.map((type) => type.toString().split('.').last).toList(),
      'roadAccess': roadAccess.toString().split('.').last,
      'status': status.toString().split('.').last,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
      'metadata': metadata,
    };
  }
}

class PropertyLocation {
  final double latitude;
  final double longitude;
  final String address;
  final String city;
  final String state;
  final String pincode;

  PropertyLocation({
    required this.latitude,
    required this.longitude,
    required this.address,
    required this.city,
    required this.state,
    required this.pincode,
  });

  factory PropertyLocation.fromMap(Map<String, dynamic> map) {
    return PropertyLocation(
      latitude: (map['latitude'] ?? 0).toDouble(),
      longitude: (map['longitude'] ?? 0).toDouble(),
      address: map['address'] ?? '',
      city: map['city'] ?? '',
      state: map['state'] ?? '',
      pincode: map['pincode'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'latitude': latitude,
      'longitude': longitude,
      'address': address,
      'city': city,
      'state': state,
      'pincode': pincode,
    };
  }
}

class PropertyDocument {
  final String name;
  final String url;
  final String type; // 7/12, Ferfar, NA, Court Cases
  final DateTime uploadedAt;

  PropertyDocument({
    required this.name,
    required this.url,
    required this.type,
    required this.uploadedAt,
  });

  factory PropertyDocument.fromMap(Map<String, dynamic> map) {
    return PropertyDocument(
      name: map['name'] ?? '',
      url: map['url'] ?? '',
      type: map['type'] ?? '',
      uploadedAt: (map['uploadedAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'url': url,
      'type': type,
      'uploadedAt': Timestamp.fromDate(uploadedAt),
    };
  }
}