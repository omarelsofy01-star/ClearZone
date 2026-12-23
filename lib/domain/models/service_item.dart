import 'package:material_ui/material_ui.dart';

enum ServiceCategory {
  all('All Services'),
  cleaning('Cleaning'),
  protection('Protection & Outdoors'),
  advisory('Operations & Advisory');

  const ServiceCategory(this.label);
  final String label;
}

class ServiceItem {
  const ServiceItem({
    required this.id,
    required this.title,
    required this.shortTitle,
    required this.category,
    required this.summary,
    required this.fullDescription,
    required this.icon,
    required this.deliverables,
    required this.idealFor,
    required this.slaLabel,
    this.imageAsset,
    this.isFeaturedBento = false,
  });

  final String id;
  final String title;
  final String shortTitle;
  final ServiceCategory category;
  final String summary;
  final String fullDescription;
  final IconData icon;
  final List<String> deliverables;
  final List<String> idealFor;
  final String slaLabel;
  final String? imageAsset;
  final bool isFeaturedBento;
}
