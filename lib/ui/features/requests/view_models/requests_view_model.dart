import 'package:flutter/foundation.dart';

import '../../../../data/repositories/consultation_repository.dart';
import '../../../../domain/models/consultation_request.dart';

class RequestsViewModel extends ChangeNotifier {
  RequestsViewModel({required this._repository});

  final ConsultationRepository _repository;

  List<ConsultationRequest> _requests = const [];
  List<ConsultationRequest> get requests => _requests;

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  bool _isSubmitting = false;
  bool get isSubmitting => _isSubmitting;

  Future<void> load() async {
    _isLoading = true;
    notifyListeners();
    try {
      _requests = await _repository.loadRequests();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<ConsultationRequest> submitRequest({
    required String clientName,
    required String email,
    required String phone,
    required String country,
    required String propertyType,
    required String propertySize,
    required List<String> serviceIds,
    required String preferredDate,
    required String notes,
  }) async {
    _isSubmitting = true;
    notifyListeners();
    try {
      final now = DateTime.now();
      final suffix = (now.millisecondsSinceEpoch % 900 + 100).toString();
      final request = ConsultationRequest(
        id: 'CZ-${now.year}-$suffix',
        clientName: clientName.trim(),
        email: email.trim(),
        phone: phone.trim(),
        country: country,
        propertyType: propertyType,
        propertySize: propertySize.trim(),
        serviceIds: List<String>.from(serviceIds),
        preferredDate: preferredDate.trim().isEmpty
            ? 'Flexible'
            : preferredDate.trim(),
        notes: notes.trim(),
        status: RequestStatus.underReview,
        createdAt: now,
      );
      _requests = [request, ..._requests];
      await _repository.saveRequests(_requests);
      return request;
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }

  Future<void> cycleStatus(String id) async {
    final next = _requests.map((r) {
      if (r.id != id) return r;
      final nextIndex = (r.status.index + 1) % RequestStatus.values.length;
      return r.copyWith(status: RequestStatus.values[nextIndex]);
    }).toList();
    _requests = next;
    notifyListeners();
    await _repository.saveRequests(_requests);
  }

  Future<void> deleteRequest(String id) async {
    _requests = _requests.where((r) => r.id != id).toList();
    notifyListeners();
    await _repository.saveRequests(_requests);
  }
}
