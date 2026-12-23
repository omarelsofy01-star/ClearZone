import 'package:material_ui/material_ui.dart';

import '../../domain/models/property_sector.dart';
import '../../domain/models/regional_office.dart';
import '../../domain/models/service_item.dart';

class ClearzoneCatalogRepository {
  const ClearzoneCatalogRepository();

  static const String brandName = 'Clearzone';
  static const String brandDisplayName = 'Clear Zone';
  static const String tagline = 'CLEAR AS CRYSTAL';
  static const String subTagline = 'PROFESSIONAL FACILITY MANAGEMENT SOLUTIONS';
  static const String email = 'INFO@CLEARZONE.CO';
  static const String emailLaunch = 'info@clearzone.co';
  static const String phone = '+201274441055';
  static const String regionsSummary = 'Egypt • Turkey • Syria';

  static const String aboutHeadline = 'ABOUT US';
  static const String aboutSubheading =
      'A Trusted Partner in Facility Management';
  static const String aboutBody1 =
      'Clear Zone is a specialized facility and property management company delivering professional services across Egypt, Turkey, and Syria.';
  static const String aboutBody2 =
      'We transform complex building operations into smooth, organized, and reliable systems – helping property owners and developers achieve higher efficiency, better performance, and long-term asset value.';
  static const String aboutBody3 =
      'With regional expertise and strong professional networks, we provide integrated solutions designed to keep properties running clearly, safely, and effectively.';

  static const String promiseHeadline = 'OUR PROMISE';
  static const String promiseTagline = 'Clear Solutions. Reliable Performance.';
  static const String promiseStatement =
      'AT CLEAR ZONE, WE BELIEVE THAT WELL-MANAGED PROPERTIES CREATE BETTER EXPERIENCES.';
  static const String promiseClosing =
      'WE DON’T JUST COMPLETE TASKS – WE MANAGE ASSETS WITH CLARITY AND RESPONSIBILITY.';

  static const List<String> promisePillars = [
    'Operational transparency',
    'Professional standards',
    'Long-term partnerships',
    'Preventive maintenance',
    'Smart management systems',
  ];

  static const String whyHeadline = 'WHY CLEAR ZONE';
  static const String whyTagline = 'The Clear Advantage';
  static const String whyStatement =
      'WE BUILD LONG-TERM RELATIONSHIPS BASED ON TRUST, MEASURABLE PERFORMANCE, AND PROFESSIONAL EXCELLENCE.';

  static const List<String> whyAdvantages = [
    'Regional experience across multiple markets',
    'A strong and reliable network of service providers',
    'Fully integrated solutions from planning to operation',
    'An asset-management mindset',
    'Deep understanding of the Egyptian market',
  ];

  static const String ctaHeadline = 'Ready to Bring Clarity to Your Property?';
  static const String ctaBody =
      'Whether you need full facility management or specialized services, our team is ready to support you with smart, efficient, and professional solutions.';

  static const List<ServiceItem> services = [
    ServiceItem(
      id: 'commercial-cleaning',
      title: 'Commercial Cleaning Services',
      shortTitle: 'Commercial\nCleaning',
      category: ServiceCategory.cleaning,
      summary:
          'Professional cleaning programs for offices, factories, and commercial facilities, delivered with trained teams, modern equipment, and strict quality standards.',
      fullDescription:
          'Ongoing, scheduled cleaning programs tailored to high-traffic corporate offices, factories, and retail venues. Every site is managed with supervisor checklists, eco-conscious supplies, and transparent quality audits.',
      icon: Icons.corporate_fare_rounded,
      imageAsset: 'assets/images/commercial_cleaning.jpg',
      isFeaturedBento: true,
      slaLabel: 'Daily / Shift-Based Programs',
      deliverables: [
        'Dedicated trained cleaning teams & on-site supervisors',
        'Modern mechanized floor & glass care equipment',
        'Strict hygiene & quality assurance inspection checklists',
        'Consumables planning & restocking management',
        'Shift scheduling aligned to business hours',
      ],
      idealFor: [
        'Commercial buildings & office complexes',
        'Retail and mixed-use developments',
        'Factories & light industrial sites',
      ],
    ),
    ServiceItem(
      id: 'deep-cleaning',
      title: 'Deep Cleaning Services',
      shortTitle: 'Deep\nCleaning',
      category: ServiceCategory.cleaning,
      summary:
          'Specialized intensive cleaning for detailed hygiene and restoration, ideal for post-construction, seasonal, and high-use environments.',
      fullDescription:
          'Restore surfaces and interiors to crystal-clear condition with intensive sanitization, post-construction handover detailing, high-level facade and atrium work, and seasonal deep-clean cycles.',
      icon: Icons.auto_awesome_rounded,
      imageAsset: 'assets/images/deep_cleaning.jpg',
      isFeaturedBento: true,
      slaLabel: 'On-Demand & Seasonal',
      deliverables: [
        'Post-construction debris & fine-dust handover detailing',
        'Steam sanitization of high-touch & high-use zones',
        'Marble, stone, carpet, and upholstery restoration',
        'Kitchen, restroom, and HVAC vent intensive hygiene',
        'Before-and-after photographic completion report',
      ],
      idealFor: [
        'Real estate developers & handover teams',
        'Hospitality and healthcare facilities',
        'Seasonal residential & commercial refreshes',
      ],
    ),
    ServiceItem(
      id: 'pest-control',
      title: 'Pest Control Solutions',
      shortTitle: 'Pest Control\nSolutions',
      category: ServiceCategory.protection,
      summary:
          'Certified pest management services focused on safety, prevention, and long-term protection for residential and commercial properties.',
      fullDescription:
          'Integrated pest management (IPM) programs combining certified safe treatments, perimeter monitoring, exclusion recommendations, and documented preventive schedules for total peace of mind.',
      icon: Icons.shield_outlined,
      imageAsset: 'assets/images/pest_control.jpg',
      isFeaturedBento: true,
      slaLabel: 'Preventive Monthly / Quarterly',
      deliverables: [
        'Comprehensive site risk & entry-point inspection',
        'Certified low-toxicity interior & exterior treatments',
        'Scheduled preventive monitoring stations',
        'Full safety compliance & treatment logs',
        'Rapid reactive response callouts',
      ],
      idealFor: [
        'Residential compounds & gated communities',
        'Hospitality and healthcare facilities',
        'Commercial buildings & food-service spaces',
      ],
    ),
    ServiceItem(
      id: 'landscape-outdoor',
      title: 'Landscape & Outdoor Management',
      shortTitle: 'Landscape &\nOutdoor',
      category: ServiceCategory.protection,
      summary:
          'Complete landscaping solutions including design, maintenance, and irrigation to keep outdoor spaces attractive and sustainable.',
      fullDescription:
          'Keep courtyards, gardens, plazas, and gated-community greenery thriving year-round with sustainable irrigation optimization, seasonal planting, lawn care, and architectural pruning.',
      icon: Icons.park_outlined,
      imageAsset: 'assets/images/landscape_management.jpg',
      isFeaturedBento: true,
      slaLabel: 'Continuous Year-Round Care',
      deliverables: [
        'Landscape design, turf care & seasonal planting',
        'Smart irrigation setup, calibration & leak checks',
        'Precision pruning, hedging & tree maintenance',
        'Outdoor hardscape & walkway upkeep',
        'Water-efficiency and sustainability planning',
      ],
      idealFor: [
        'Residential compounds & gated communities',
        'Hospitality resorts & corporate campuses',
        'Retail plazas & mixed-use developments',
      ],
    ),
    ServiceItem(
      id: 'leasing-support',
      title: 'Leasing Support Services',
      shortTitle: 'Leasing\nSupport',
      category: ServiceCategory.advisory,
      summary:
          'Operational support for unit preparation, tenant coordination, and handover to ensure smooth and efficient leasing processes.',
      fullDescription:
          'Bridge the gap between construction, leasing, and daily operations. We prepare units for showings, manage snag lists, coordinate tenant move-ins and fit-outs, and run structured handover inspections.',
      icon: Icons.key_outlined,
      slaLabel: 'Unit Turnaround & Handover',
      deliverables: [
        'Pre-lease unit readiness & snagging coordination',
        'Structured tenant move-in / move-out checklists',
        'Fit-out supervision & site access coordination',
        'Utility & key handover documentation',
        'Ongoing tenant operational communication',
      ],
      idealFor: [
        'Real estate developers and investors',
        'Commercial buildings & office complexes',
        'Retail and mixed-use developments',
      ],
    ),
    ServiceItem(
      id: 'engineering-maintenance',
      title: 'Engineering & Maintenance',
      shortTitle: 'Engineering &\nMaintenance',
      category: ServiceCategory.advisory,
      summary:
          'Preventive and responsive maintenance for buildings and MEP systems to ensure safety, performance, and continuous operation.',
      fullDescription:
          'Protect critical building infrastructure with planned preventive maintenance (PPM) and fast corrective engineering support covering HVAC, electrical, plumbing, fire-safety, and civil systems.',
      icon: Icons.engineering_outlined,
      slaLabel: '24/7 Preventive & Reactive',
      deliverables: [
        'Planned Preventive Maintenance (PPM) schedules',
        'HVAC, electrical & plumbing (MEP) diagnostics',
        'Asset lifecycle & spare-parts inventory tracking',
        'Emergency breakdown response & root-cause reporting',
        'Safety inspections & regulatory readiness',
      ],
      idealFor: [
        'Commercial buildings & office complexes',
        'Hospitality and healthcare facilities',
        'Residential compounds & gated communities',
      ],
    ),
    ServiceItem(
      id: 'property-consulting',
      title: 'Property Management Consulting',
      shortTitle: 'Property\nConsulting',
      category: ServiceCategory.advisory,
      summary:
          'Professional advisory services to structure operations, manage teams, and optimize property performance and asset value.',
      fullDescription:
          'Strategic operational advisory helping property owners and developers establish KPI frameworks, vendor governance, operating budgets, SOPs, and long-term asset appreciation plans.',
      icon: Icons.insights_rounded,
      slaLabel: 'Advisory & Retainer Engagements',
      deliverables: [
        'FM operating model & SOP documentation',
        'Service-charge budgeting & cost optimization',
        'Vendor sourcing, tendering & SLA governance',
        'Team structure, training & KPI dashboards',
        'Pre-opening operational readiness planning',
      ],
      idealFor: [
        'Real estate developers and investors',
        'Mixed-use & multi-site portfolios',
        'Commercial & residential owners’ associations',
      ],
    ),
  ];

  static const List<PropertySector> sectors = [
    PropertySector(
      id: 'residential',
      title: 'Residential compounds and gated communities',
      shortLabel: 'Residential\nCompounds',
      description:
          'Integrated daily upkeep, lush green spaces, certified pest protection, and responsive engineering that elevate resident comfort and preserve community standards.',
      icon: Icons.villa_outlined,
      recommendedServiceIds: [
        'landscape-outdoor',
        'pest-control',
        'engineering-maintenance',
      ],
      highlights: [
        'Common-area hygiene & landscaped boulevards',
        'Preventive MEP & utility reliability',
        'Safe, family-friendly pest prevention',
      ],
    ),
    PropertySector(
      id: 'commercial',
      title: 'Commercial buildings and office complexes',
      shortLabel: 'Commercial\nBuildings',
      description:
          'Uninterrupted building performance, spotless executive workspaces, and transparent operational reporting designed for corporate tenants.',
      icon: Icons.apartment_rounded,
      recommendedServiceIds: [
        'commercial-cleaning',
        'engineering-maintenance',
        'leasing-support',
      ],
      highlights: [
        'After-hours office & lobby cleaning programs',
        '24/7 MEP uptime & HVAC efficiency',
        'Smooth tenant fit-out & handover support',
      ],
    ),
    PropertySector(
      id: 'hospitality',
      title: 'Hospitality and healthcare facilities',
      shortLabel: 'Hospitality &\nHealthcare',
      description:
          'Strict hygiene protocols, discreet guest-facing execution, and certified safety practices where cleanliness and reliability are mission-critical.',
      icon: Icons.local_hospital_outlined,
      recommendedServiceIds: [
        'deep-cleaning',
        'pest-control',
        'engineering-maintenance',
      ],
      highlights: [
        'Clinical-grade sanitization & deep hygiene',
        'Auditable pest-free safety compliance',
        'Zero-downtime building systems maintenance',
      ],
    ),
    PropertySector(
      id: 'retail',
      title: 'Retail and mixed-use developments',
      shortLabel: 'Retail &\nMixed-Use',
      description:
          'High-footfall appearance management, outdoor plaza upkeep, and seamless multi-tenant coordination under one clear operational system.',
      icon: Icons.storefront_outlined,
      recommendedServiceIds: [
        'commercial-cleaning',
        'landscape-outdoor',
        'leasing-support',
      ],
      highlights: [
        'Continuous high-traffic concourse & facade care',
        'Attractive exterior plazas & walkways',
        'Fast retail unit turnover & coordination',
      ],
    ),
    PropertySector(
      id: 'developers',
      title: 'Real estate developers and investors',
      shortLabel: 'Developers &\nInvestors',
      description:
          'Asset-management mindset from pre-opening consulting through post-construction deep cleaning, handover readiness, and long-term portfolio value protection.',
      icon: Icons.domain_verification_outlined,
      recommendedServiceIds: [
        'property-consulting',
        'deep-cleaning',
        'leasing-support',
      ],
      highlights: [
        'Operational structuring & SOP development',
        'Post-construction handover detailing',
        'Service-charge optimization & KPI clarity',
      ],
    ),
  ];

  static const List<RegionalOffice> regions = [
    RegionalOffice(
      country: 'Egypt',
      role: 'Primary Hub & Market Expertise',
      description:
          'Deep understanding of the Egyptian real estate and facility management market with established service networks supporting residential, commercial, and mixed-use developments.',
      coverageCities: 'Cairo • New Cairo • Giza • Alexandria • North Coast',
      badgeText: 'CORE MARKET',
    ),
    RegionalOffice(
      country: 'Turkey',
      role: 'Regional Operations Network',
      description:
          'Cross-border standards and reliable specialist partners delivering structured property care, engineering maintenance, and advisory solutions.',
      coverageCities: 'Istanbul • Regional Commercial Hubs',
      badgeText: 'REGIONAL',
    ),
    RegionalOffice(
      country: 'Syria',
      role: 'Expanding Service Presence',
      description:
          'Bringing Clear Zone’s organized systems, preventive maintenance culture, and trusted vendor partnerships to growing property portfolios.',
      coverageCities: 'Major Urban & Commercial Centers',
      badgeText: 'REGIONAL',
    ),
  ];

  static const List<String> supportedCountries = ['Egypt', 'Turkey', 'Syria'];

  static ServiceItem? findServiceById(String id) {
    for (final s in services) {
      if (s.id == id) return s;
    }
    return null;
  }
}
