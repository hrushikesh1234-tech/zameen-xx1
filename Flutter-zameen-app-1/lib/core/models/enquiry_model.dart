import 'package:cloud_firestore/cloud_firestore.dart';

enum EnquiryStatus { pending, inProgress, contacted, closed }

class EnquiryModel {
  final String id;
  final String buyerId;
  final String propertyId;
  final String agentId;
  final String buyerName;
  final String buyerPhone;
  final String buyerEmail;
  final String message;
  final EnquiryStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? adminNotes;
  final Map<String, dynamic>? metadata;

  EnquiryModel({
    required this.id,
    required this.buyerId,
    required this.propertyId,
    required this.agentId,
    required this.buyerName,
    required this.buyerPhone,
    required this.buyerEmail,
    required this.message,
    this.status = EnquiryStatus.pending,
    required this.createdAt,
    required this.updatedAt,
    this.adminNotes,
    this.metadata,
  });

  factory EnquiryModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return EnquiryModel(
      id: doc.id,
      buyerId: data['buyerId'] ?? '',
      propertyId: data['propertyId'] ?? '',
      agentId: data['agentId'] ?? '',
      buyerName: data['buyerName'] ?? '',
      buyerPhone: data['buyerPhone'] ?? '',
      buyerEmail: data['buyerEmail'] ?? '',
      message: data['message'] ?? '',
      status: EnquiryStatus.values.firstWhere(
        (e) => e.toString().split('.').last == data['status'],
        orElse: () => EnquiryStatus.pending,
      ),
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: (data['updatedAt'] as Timestamp).toDate(),
      adminNotes: data['adminNotes'],
      metadata: data['metadata'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'buyerId': buyerId,
      'propertyId': propertyId,
      'agentId': agentId,
      'buyerName': buyerName,
      'buyerPhone': buyerPhone,
      'buyerEmail': buyerEmail,
      'message': message,
      'status': status.toString().split('.').last,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
      'adminNotes': adminNotes,
      'metadata': metadata,
    };
  }

  EnquiryModel copyWith({
    String? id,
    String? buyerId,
    String? propertyId,
    String? agentId,
    String? buyerName,
    String? buyerPhone,
    String? buyerEmail,
    String? message,
    EnquiryStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? adminNotes,
    Map<String, dynamic>? metadata,
  }) {
    return EnquiryModel(
      id: id ?? this.id,
      buyerId: buyerId ?? this.buyerId,
      propertyId: propertyId ?? this.propertyId,
      agentId: agentId ?? this.agentId,
      buyerName: buyerName ?? this.buyerName,
      buyerPhone: buyerPhone ?? this.buyerPhone,
      buyerEmail: buyerEmail ?? this.buyerEmail,
      message: message ?? this.message,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      adminNotes: adminNotes ?? this.adminNotes,
      metadata: metadata ?? this.metadata,
    );
  }
}