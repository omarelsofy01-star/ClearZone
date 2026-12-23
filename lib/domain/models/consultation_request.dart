enum RequestStatus {
  underReview('Under Review'),
  scheduled('Site Visit Scheduled'),
  proposalSent('Proposal Sent');

  const RequestStatus(this.label);
  final String label;

  static RequestStatus fromName(String? value) {
    return RequestStatus.values.firstWhere(
      (s) => s.name == value,
      orElse: () => RequestStatus.underReview,
    );
  }
}

class ConsultationRequest {
  const ConsultationRequest({
    required this.id,
    required this.clientName,
    required this.email,
    required this.phone,
    required this.country,
    required this.propertyType,
    required this.propertySize,
    required this.serviceIds,
    required this.preferredDate,
    required this.notes,
    required this.status,
    required this.createdAt,
  });

  final String id;
  final String clientName;
  final String email;
  final String phone;
  final String country;
  final String propertyType;
  final String propertySize;
  final List<String> serviceIds;
  final String preferredDate;
  final String notes;
  final RequestStatus status;
  final DateTime createdAt;

  ConsultationRequest copyWith({
    RequestStatus? status,
  }) {
    return ConsultationRequest(
      id: id,
      clientName: clientName,
      email: email,
      phone: phone,
      country: country,
      propertyType: propertyType,
      propertySize: propertySize,
      serviceIds: serviceIds,
      preferredDate: preferredDate,
      notes: notes,
      status: status ?? this.status,
      createdAt: createdAt,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'clientName': clientName,
        'email': email,
        'phone': phone,
        'country': country,
        'propertyType': propertyType,
        'propertySize': propertySize,
        'serviceIds': serviceIds,
        'preferredDate': preferredDate,
        'notes': notes,
        'status': status.name,
        'createdAt': createdAt.toIso8601String(),
      };

  factory ConsultationRequest.fromJson(Map<String, dynamic> json) {
    return ConsultationRequest(
      id: json['id'] as String? ?? '',
      clientName: json['clientName'] as String? ?? '',
      email: json['email'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      country: json['country'] as String? ?? 'Egypt',
      propertyType: json['propertyType'] as String? ?? '',
      propertySize: json['propertySize'] as String? ?? '',
      serviceIds: (json['serviceIds'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
      preferredDate: json['preferredDate'] as String? ?? '',
      notes: json['notes'] as String? ?? '',
      status: RequestStatus.fromName(json['status'] as String?),
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }
}
