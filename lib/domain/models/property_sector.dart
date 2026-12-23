import 'package:material_ui/material_ui.dart';

class PropertySector {
  const PropertySector({
    required this.id,
    required this.title,
    required this.shortLabel,
    required this.description,
    required this.icon,
    required this.recommendedServiceIds,
    required this.highlights,
  });

  final String id;
  final String title;
  final String shortLabel;
  final String description;
  final IconData icon;
  final List<String> recommendedServiceIds;
  final List<String> highlights;
}
