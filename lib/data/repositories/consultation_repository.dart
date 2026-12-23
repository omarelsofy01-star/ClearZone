import 'dart:convert';

import '../../domain/models/consultation_request.dart';
import '../services/local_storage_service.dart';

class ConsultationRepository {
  ConsultationRepository({required this._storageService});

  final LocalStorageService _storageService;
  static const _storageKey = 'clearzone_consultation_requests_v1';

  Future<List<ConsultationRequest>> loadRequests() async {
    final raw = await _storageService.readString(_storageKey);
    if (raw == null || raw.isEmpty) {
      final seeded = _defaultSampleRequests();
      await saveRequests(seeded);
      return seeded;
    }
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(ConsultationRequest.fromJson)
          .toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    } catch (_) {
      return _defaultSampleRequests();
    }
  }

  Future<void> saveRequests(List<ConsultationRequest> requests) async {
    final encoded = jsonEncode(requests.map((r) => r.toJson()).toList());
    await _storageService.writeString(_storageKey, encoded);
  }

  List<ConsultationRequest> _defaultSampleRequests() {
    final now = DateTime.now();
    return [
      ConsultationRequest(
        id: 'CZ-2026-014',
        clientName: 'Sample — Nile Business Park',
        email: 'operations@example.com',
        phone: '+201000000000',
        country: 'Egypt',
        propertyType: 'Commercial buildings and office complexes',
        propertySize: '18,500 sqm',
        serviceIds: ['commercial-cleaning', 'engineering-maintenance'],
        preferredDate: 'Next Monday, 10:00 AM',
        notes:
            'Example request: Full FM proposal covering daily office cleaning and preventive MEP schedule.',
        status: RequestStatus.proposalSent,
        createdAt: now.subtract(const Duration(days: 3)),
      ),
      ConsultationRequest(
        id: 'CZ-2026-019',
        clientName: 'Sample — Palm Residence Compound',
        email: 'community@example.com',
        phone: '+201200000000',
        country: 'Egypt',
        propertyType: 'Residential compounds and gated communities',
        propertySize: '42,000 sqm',
        serviceIds: ['landscape-outdoor', 'pest-control'],
        preferredDate: 'This Thursday, 2:00 PM',
        notes:
            'Example request: Seasonal irrigation audit and certified perimeter pest protection plan.',
        status: RequestStatus.scheduled,
        createdAt: now.subtract(const Duration(days: 1)),
      ),
    ];
  }
}
