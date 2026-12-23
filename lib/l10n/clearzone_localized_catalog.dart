import 'package:material_ui/material_ui.dart';

import '../domain/models/property_sector.dart';
import '../domain/models/regional_office.dart';
import '../domain/models/service_item.dart';
import 'app_language.dart';

class ClearzoneLocalizedCatalog {
  const ClearzoneLocalizedCatalog._();

  static List<ServiceItem> servicesFor(AppLanguage language) => switch (language) {
        AppLanguage.en => _servicesEn,
        AppLanguage.ar => _servicesAr,
        AppLanguage.tr => _servicesTr,
      };

  static List<PropertySector> sectorsFor(AppLanguage language) =>
      switch (language) {
        AppLanguage.en => _sectorsEn,
        AppLanguage.ar => _sectorsAr,
        AppLanguage.tr => _sectorsTr,
      };

  static List<RegionalOffice> regionsFor(AppLanguage language) =>
      switch (language) {
        AppLanguage.en => _regionsEn,
        AppLanguage.ar => _regionsAr,
        AppLanguage.tr => _regionsTr,
      };

  static ServiceItem? findServiceById(String id, AppLanguage language) {
    for (final s in servicesFor(language)) {
      if (s.id == id) return s;
    }
    return null;
  }

  static PropertySector? findSectorById(String id, AppLanguage language) {
    for (final s in sectorsFor(language)) {
      if (s.id == id) return s;
    }
    return null;
  }

  static String sectorTitleForStoredValue(
    String storedValue,
    AppLanguage language,
  ) {
    for (final lang in AppLanguage.values) {
      for (final sector in sectorsFor(lang)) {
        if (sector.title == storedValue || sector.id == storedValue) {
          return findSectorById(sector.id, language)?.title ?? storedValue;
        }
      }
    }
    return storedValue;
  }

  // ---------------------------------------------------------------------------
  // ENGLISH
  // ---------------------------------------------------------------------------
  static const List<ServiceItem> _servicesEn = [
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

  static const List<PropertySector> _sectorsEn = [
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

  static const List<RegionalOffice> _regionsEn = [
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

  // ---------------------------------------------------------------------------
  // ARABIC
  // ---------------------------------------------------------------------------
  static const List<ServiceItem> _servicesAr = [
    ServiceItem(
      id: 'commercial-cleaning',
      title: 'خدمات التنظيف التجاري',
      shortTitle: 'التنظيف\nالتجاري',
      category: ServiceCategory.cleaning,
      summary:
          'برامج تنظيف احترافية للمكاتب والمصانع والمنشآت التجارية عبر فرق مدرّبة ومعدات حديثة ومعايير جودة صارمة.',
      fullDescription:
          'برامج تنظيف دورية ومجدولة مصمّمة خصيصاً للمكاتب الإدارية والمصانع والمراكز التجارية عالية الكثافة، مع إشراف ميداني ومواد صديقة للبيئة وتقارير جودة شفافة.',
      icon: Icons.corporate_fare_rounded,
      imageAsset: 'assets/images/commercial_cleaning.jpg',
      isFeaturedBento: true,
      slaLabel: 'برامج يومية / بنظام الورديات',
      deliverables: [
        'فرق تنظيف مدرّبة ومشرفون ميدانيون مخصصون',
        'معدات حديثة ومميكنة للعناية بالأرضيات والزجاج',
        'قوائم فحص صارمة للنظافة وضمان الجودة',
        'إدارة وتخطيط المستهلكات وإعادة التوريد',
        'جداول عمل مرنة متوافقة مع ساعات التشغيل',
      ],
      idealFor: [
        'المباني التجارية والمجمعات الإدارية',
        'مشاريع التجزئة والمشاريع متعددة الاستخدامات',
        'المصانع والمنشآت الصناعية الخفيفة',
      ],
    ),
    ServiceItem(
      id: 'deep-cleaning',
      title: 'خدمات التنظيف العميق',
      shortTitle: 'التنظيف\nالعميق',
      category: ServiceCategory.cleaning,
      summary:
          'تنظيف تخصصي مكثف للنظافة الدقيقة وإعادة التأهيل، مثالي لما بعد الإنشاء والتنظيف الموسمي والبيئات عالية الاستخدام.',
      fullDescription:
          'استعد بريق الأسطح والمساحات الداخلية بحلول تعقيم عميق وتنظيف ما بعد التشطيب وتلميع الواجهات والأتريوم وبرامج التجديد الموسمية.',
      icon: Icons.auto_awesome_rounded,
      imageAsset: 'assets/images/deep_cleaning.jpg',
      isFeaturedBento: true,
      slaLabel: 'حسب الطلب وموسمياً',
      deliverables: [
        'تنظيف دقيق لما بعد الإنشاء وإزالة الغبار الناعم قبل التسليم',
        'تعقيم بالبخار للمناطق عالية التلامس والاستخدام',
        'ترميم وتلميع الرخام والأحجار والسجاد والمفروشات',
        'نظافة مكثفة للمطابخ ودورات المياه وفتحات التكييف',
        'تقرير مصوّر قبل وبعد إتمام الخدمة',
      ],
      idealFor: [
        'المطورون العقاريون وفرق التسليم',
        'منشآت الضيافة والرعاية الصحية',
        'التجديد الموسمي للوحدات السكنية والتجارية',
      ],
    ),
    ServiceItem(
      id: 'pest-control',
      title: 'حلول مكافحة الآفات',
      shortTitle: 'مكافحة\nالآفات',
      category: ServiceCategory.protection,
      summary:
          'خدمات معتمدة لإدارة ومكافحة الآفات تركز على السلامة والوقاية والحماية طويلة الأمد للعقارات السكنية والتجارية.',
      fullDescription:
          'برامج متكاملة لإدارة الآفات (IPM) تجمع بين المعالجات الآمنة المعتمدة ومراقبة المحيط وتوصيات الإغلاق الوقائي وجداول المتابعة الموثّقة.',
      icon: Icons.shield_outlined,
      imageAsset: 'assets/images/pest_control.jpg',
      isFeaturedBento: true,
      slaLabel: 'وقائي شهري / ربع سنوي',
      deliverables: [
        'فحص شامل لمخاطر الموقع ونقاط الدخول المحتملة',
        'معالجات داخلية وخارجية معتمدة ومنخفضة السمية',
        'محطات مراقبة وقائية مجدولة',
        'سجلات كاملة للامتثال والسلامة والمعالجات',
        'استجابة سريعة للحالات الطارئة',
      ],
      idealFor: [
        'المجمعات السكنية والكمبوندات المغلقة',
        'منشآت الضيافة والرعاية الصحية',
        'المباني التجارية ومناطق خدمات الطعام',
      ],
    ),
    ServiceItem(
      id: 'landscape-outdoor',
      title: 'إدارة اللاندسكيب والمساحات الخارجية',
      shortTitle: 'اللاندسكيب\nوالخارجية',
      category: ServiceCategory.protection,
      summary:
          'حلول متكاملة لتنسيق الحدائق تشمل التصميم والصيانة وشبكات الري للحفاظ على مساحات خارجية جذابة ومستدامة.',
      fullDescription:
          'حافظ على حيوية الحدائق والساحات والمسطحات الخضراء طوال العام عبر تحسين أنظمة الري والزراعة الموسمية والعناية بالعشب والتقليم الاحترافي.',
      icon: Icons.park_outlined,
      imageAsset: 'assets/images/landscape_management.jpg',
      isFeaturedBento: true,
      slaLabel: 'رعاية مستمرة طوال العام',
      deliverables: [
        'تصميم اللاندسكيب والعناية بالمسطحات والزراعة الموسمية',
        'تركيب ومعايرة شبكات الري الذكي وكشف التسريبات',
        'تقليم دقيق للشجيرات والأسوار النباتية والأشجار',
        'صيانة الممرات والعناصر الصلبة في المساحات الخارجية',
        'تخطيط كفاءة استهلاك المياه والاستدامة',
      ],
      idealFor: [
        'المجمعات السكنية والكمبوندات المغلقة',
        'المنتجعات الفندقية والمجمعات الإدارية',
        'الساحات التجارية والمشاريع متعددة الاستخدامات',
      ],
    ),
    ServiceItem(
      id: 'leasing-support',
      title: 'خدمات دعم التأجير',
      shortTitle: 'دعم\nالتأجير',
      category: ServiceCategory.advisory,
      summary:
          'دعم تشغيلي لتجهيز الوحدات والتنسيق مع المستأجرين والتسليم لضمان عمليات تأجير سلسة وفعّالة.',
      fullDescription:
          'نسد الفجوة بين الإنشاءات والتأجير والتشغيل اليومي عبر تجهيز الوحدات للمعاينة، وإدارة قوائم الملاحظات، وتنسيق دخول المستأجرين وأعمال التجهيز والتسليم.',
      icon: Icons.key_outlined,
      slaLabel: 'تجهيز وتسليم الوحدات',
      deliverables: [
        'تجهيز الوحدات قبل التأجير وتنسيق إغلاق الملاحظات',
        'قوائم فحص منظمة لاستلام وتسليم المستأجرين',
        'الإشراف على أعمال التجهيز وتنسيق تصاريح الدخول',
        'توثيق تسليم المفاتيح والمرافق والعدادات',
        'تواصل تشغيلي مستمر مع المستأجرين',
      ],
      idealFor: [
        'المطورون العقاريون والمستثمرون',
        'المباني التجارية والمجمعات الإدارية',
        'مشاريع التجزئة والمشاريع متعددة الاستخدامات',
      ],
    ),
    ServiceItem(
      id: 'engineering-maintenance',
      title: 'الهندسة والصيانة',
      shortTitle: 'الهندسة\nوالصيانة',
      category: ServiceCategory.advisory,
      summary:
          'صيانة وقائية وتصحيحية للمباني وأنظمة الميكانيكا والكهرباء والسباكة (MEP) لضمان السلامة والأداء واستمرارية التشغيل.',
      fullDescription:
          'احمِ البنية التحتية الحيوية لمبناك عبر خطط الصيانة الوقائية المجدولة (PPM) والدعم الهندسي السريع لأنظمة التكييف والكهرباء والسباكة والحريق.',
      icon: Icons.engineering_outlined,
      slaLabel: 'وقائي وتصحيحي 24/7',
      deliverables: [
        'جداول الصيانة الوقائية المخططة (PPM)',
        'فحص وتشخيص أنظمة التكييف والكهرباء والسباكة (MEP)',
        'تتبع دورة حياة الأصول ومخزون قطع الغيار',
        'الاستجابة للأعطال الطارئة وتقارير تحليل الأسباب الجذرية',
        'فحوصات السلامة والجاهزية التنظيمية',
      ],
      idealFor: [
        'المباني التجارية والمجمعات الإدارية',
        'منشآت الضيافة والرعاية الصحية',
        'المجمعات السكنية والكمبوندات المغلقة',
      ],
    ),
    ServiceItem(
      id: 'property-consulting',
      title: 'استشارات إدارة العقارات',
      shortTitle: 'استشارات\nالعقارات',
      category: ServiceCategory.advisory,
      summary:
          'خدمات استشارية احترافية لهيكلة العمليات وإدارة الفرق وتحسين أداء العقار وتعظيم قيمة الأصول.',
      fullDescription:
          'استشارات تشغيلية استراتيجية تساعد الملّاك والمطورين على بناء مؤشرات الأداء (KPIs)، وحوكمة الموردين، وإعداد ميزانيات التشغيل وإجراءات العمل القياسية (SOPs).',
      icon: Icons.insights_rounded,
      slaLabel: 'استشارات وعقود متابعة',
      deliverables: [
        'تطوير نموذج تشغيل إدارة المرافق وتوثيق الـ SOPs',
        'إعداد ميزانيات رسوم الخدمات وتحسين التكاليف',
        'اختيار الموردين وطرح المناقصات وحوكمة الـ SLA',
        'هيكلة الفرق والتدريب ولوحات قياس الأداء',
        'تخطيط الجاهزية التشغيلية قبل الافتتاح',
      ],
      idealFor: [
        'المطورون العقاريون والمستثمرون',
        'المحافظ العقارية متعددة المواقع',
        'اتحادات الملّاك التجارية والسكنية',
      ],
    ),
  ];

  static const List<PropertySector> _sectorsAr = [
    PropertySector(
      id: 'residential',
      title: 'المجمعات السكنية والكمبوندات المغلقة',
      shortLabel: 'المجمعات\nالسكنية',
      description:
          'صيانة يومية متكاملة ومساحات خضراء منسقة ومكافحة آفات معتمدة وهندسة سريعة الاستجابة لرفع راحة السكان والحفاظ على جودة المجتمع.',
      icon: Icons.villa_outlined,
      recommendedServiceIds: [
        'landscape-outdoor',
        'pest-control',
        'engineering-maintenance',
      ],
      highlights: [
        'نظافة المناطق المشتركة والممرات الخضراء',
        'موثوقية أنظمة الـ MEP والمرافق الوقائية',
        'وقاية آمنة وصديقة للعائلات من الآفات',
      ],
    ),
    PropertySector(
      id: 'commercial',
      title: 'المباني التجارية والمجمعات الإدارية',
      shortLabel: 'المباني\nالتجارية',
      description:
          'أداء مستمر دون انقطاع ومساحات عمل مثالية وتقارير تشغيلية شفافة مصمّمة لتلبية توقعات الشركات والمستأجرين.',
      icon: Icons.apartment_rounded,
      recommendedServiceIds: [
        'commercial-cleaning',
        'engineering-maintenance',
        'leasing-support',
      ],
      highlights: [
        'برامج تنظيف المكاتب والبهو بعد ساعات العمل',
        'استمرارية أنظمة الـ MEP وكفاءة التكييف 24/7',
        'دعم سلس لتجهيز وتسليم وحدات المستأجرين',
      ],
    ),
    PropertySector(
      id: 'hospitality',
      title: 'منشآت الضيافة والرعاية الصحية',
      shortLabel: 'الضيافة\nوالصحة',
      description:
          'بروتوكولات نظافة صارمة وتنفيذ هادئ يحترم تجربة الضيوف وممارسات سلامة معتمدة حيث لا مجال للتهاون.',
      icon: Icons.local_hospital_outlined,
      recommendedServiceIds: [
        'deep-cleaning',
        'pest-control',
        'engineering-maintenance',
      ],
      highlights: [
        'تعقيم عالي المستوى وتنظيف عميق دقيق',
        'امتثال موثّق للسلامة والبيئة الخالية من الآفات',
        'صيانة لأنظمة المبنى دون توقف في الخدمة',
      ],
    ),
    PropertySector(
      id: 'retail',
      title: 'مشاريع التجزئة والمشاريع متعددة الاستخدامات',
      shortLabel: 'التجزئة\nوالمتعددة',
      description:
          'إدارة مظهر المناطق عالية الإقبال وصيانة الساحات الخارجية والتنسيق السلس بين المستأجرين ضمن نظام تشغيلي واحد واضح.',
      icon: Icons.storefront_outlined,
      recommendedServiceIds: [
        'commercial-cleaning',
        'landscape-outdoor',
        'leasing-support',
      ],
      highlights: [
        'عناية مستمرة بالممرات المزدحمة والواجهات',
        'ساحات خارجية وممرات جذابة ومُنظّمة',
        'سرعة تجهيز وتسليم وحدات التجزئة',
      ],
    ),
    PropertySector(
      id: 'developers',
      title: 'المطورون العقاريون والمستثمرون',
      shortLabel: 'المطورون\nوالمستثمرون',
      description:
          'عقلية إدارة الأصول بدءاً من استشارات ما قبل الافتتاح والتنظيف العميق بعد الإنشاء وحتى التسليم وحماية قيمة المحفظة.',
      icon: Icons.domain_verification_outlined,
      recommendedServiceIds: [
        'property-consulting',
        'deep-cleaning',
        'leasing-support',
      ],
      highlights: [
        'هيكلة العمليات وتطوير إجراءات العمل (SOP)',
        'تنظيف وتسليم دقيق لما بعد الإنشاء',
        'تحسين تكاليف التشغيل ووضوح مؤشرات الأداء',
      ],
    ),
  ];

  static const List<RegionalOffice> _regionsAr = [
    RegionalOffice(
      country: 'Egypt',
      role: 'المركز الرئيسي وخبرة السوق',
      description:
          'فهم عميق لسوق العقارات وإدارة المرافق في مصر مع شبكات خدمة راسخة تدعم المشاريع السكنية والتجارية ومتعددة الاستخدامات.',
      coverageCities: 'القاهرة • القاهرة الجديدة • الجيزة • الإسكندرية • الساحل الشمالي',
      badgeText: 'السوق الرئيسي',
    ),
    RegionalOffice(
      country: 'Turkey',
      role: 'شبكة العمليات الإقليمية',
      description:
          'معايير دولية وشركاء متخصصون موثوقون لتقديم خدمات العناية المنظمة بالعقارات والصيانة الهندسية والاستشارات.',
      coverageCities: 'إسطنبول • المراكز التجارية الإقليمية',
      badgeText: 'إقليمي',
    ),
    RegionalOffice(
      country: 'Syria',
      role: 'تواجد خدمي متنامٍ',
      description:
          'نقل أنظمة كلير زون المنظمة وثقافة الصيانة الوقائية وشراكات الموردين الموثوقة إلى المحافظ العقارية المتنامية.',
      coverageCities: 'المراكز الحضرية والتجارية الرئيسية',
      badgeText: 'إقليمي',
    ),
  ];

  // ---------------------------------------------------------------------------
  // TURKISH
  // ---------------------------------------------------------------------------
  static const List<ServiceItem> _servicesTr = [
    ServiceItem(
      id: 'commercial-cleaning',
      title: 'Ticari Temizlik Hizmetleri',
      shortTitle: 'Ticari\nTemizlik',
      category: ServiceCategory.cleaning,
      summary:
          'Ofisler, fabrikalar ve ticari tesisler için eğitimli ekipler, modern ekipman ve sıkı kalite standartlarıyla profesyonel temizlik programları.',
      fullDescription:
          'Yoğun trafikli kurumsal ofisler, fabrikalar ve perakende alanları için planlı temizlik programları. Her saha denetçi kontrol listeleri, çevre dostu ürünler ve şeffaf kalite denetimleriyle yönetilir.',
      icon: Icons.corporate_fare_rounded,
      imageAsset: 'assets/images/commercial_cleaning.jpg',
      isFeaturedBento: true,
      slaLabel: 'Günlük / Vardiyalı Programlar',
      deliverables: [
        'Eğitimli temizlik ekipleri ve saha süpervizörleri',
        'Modern mekanik zemin ve cam bakım ekipmanları',
        'Sıkı hijyen ve kalite kontrol listeleri',
        'Sarf malzeme planlama ve stok yenileme yönetimi',
        'Çalışma saatlerine uygun vardiya planlaması',
      ],
      idealFor: [
        'Ticari binalar ve ofis kompleksleri',
        'Perakende ve karma kullanımlı projeler',
        'Fabrikalar ve hafif sanayi tesisleri',
      ],
    ),
    ServiceItem(
      id: 'deep-cleaning',
      title: 'Derinlemesine Temizlik Hizmetleri',
      shortTitle: 'Derinlemesine\nTemizlik',
      category: ServiceCategory.cleaning,
      summary:
          'Detaylı hijyen ve yenileme için uzmanlaşmış yoğun temizlik; inşaat sonrası, mevsimsel ve yoğun kullanılan alanlar için idealdir.',
      fullDescription:
          'Yoğun dezenfeksiyon, inşaat sonrası teslim temizliği, yüksek cephe/atriyum bakımı ve mevsimsel derin temizlik döngüleriyle alanlarınızı kristal netliğine kavuşturun.',
      icon: Icons.auto_awesome_rounded,
      imageAsset: 'assets/images/deep_cleaning.jpg',
      isFeaturedBento: true,
      slaLabel: 'Talep Üzerine ve Mevsimsel',
      deliverables: [
        'İnşaat sonrası ince toz ve teslim detay temizliği',
        'Yüksek temaslı alanlarda buharlı dezenfeksiyon',
        'Mermer, taş, halı ve döşeme restorasyonu',
        'Mutfak, lavabo ve HVAC menfez yoğun hijyeni',
        'Öncesi ve sonrası fotoğraflı tamamlama raporu',
      ],
      idealFor: [
        'Gayrimenkul geliştiricileri ve teslim ekipleri',
        'Konaklama ve sağlık tesisleri',
        'Mevsimsel konut ve ticari yenilemeler',
      ],
    ),
    ServiceItem(
      id: 'pest-control',
      title: 'Haşere Kontrol Çözümleri',
      shortTitle: 'Haşere\nKontrolü',
      category: ServiceCategory.protection,
      summary:
          'Konut ve ticari mülkler için güvenlik, önleme ve uzun vadeli korumaya odaklanan sertifikalı haşere yönetimi hizmetleri.',
      fullDescription:
          'Sertifikalı güvenli uygulamaları, çevre izleme istasyonlarını ve belgelenmiş önleyici takvimleri birleştiren entegre haşere yönetim (IPM) programları.',
      icon: Icons.shield_outlined,
      imageAsset: 'assets/images/pest_control.jpg',
      isFeaturedBento: true,
      slaLabel: 'Aylık / Üç Aylık Önleyici',
      deliverables: [
        'Kapsamlı saha risk ve giriş noktası analizi',
        'Sertifikalı düşük toksisiteli iç ve dış uygulamalar',
        'Planlı önleyici izleme istasyonları',
        'Tam güvenlik uyumluluk ve uygulama kayıtları',
        'Acil durumlara hızlı müdahale',
      ],
      idealFor: [
        'Konut siteleri ve kapalı yerleşimler',
        'Konaklama ve sağlık tesisleri',
        'Ticari binalar ve gıda hizmet alanları',
      ],
    ),
    ServiceItem(
      id: 'landscape-outdoor',
      title: 'Peyzaj ve Dış Alan Yönetimi',
      shortTitle: 'Peyzaj ve\nDış Alan',
      category: ServiceCategory.protection,
      summary:
          'Dış mekânları çekici ve sürdürülebilir tutmak için tasarım, bakım ve sulama dahil eksiksiz peyzaj çözümleri.',
      fullDescription:
          'Sürdürülebilir sulama optimizasyonu, mevsimsel dikim, çim bakımı ve hassas budama ile avluları, bahçeleri ve site yeşil alanlarını yıl boyunca canlı tutun.',
      icon: Icons.park_outlined,
      imageAsset: 'assets/images/landscape_management.jpg',
      isFeaturedBento: true,
      slaLabel: 'Yıl Boyu Kesintisiz Bakım',
      deliverables: [
        'Peyzaj tasarımı, çim bakımı ve mevsimsel dikim',
        'Akıllı sulama kurulumu, kalibrasyonu ve kaçak kontrolü',
        'Hassas budama, çit ve ağaç bakımı',
        'Dış sert zemin ve yürüyüş yolu bakımı',
        'Su verimliliği ve sürdürülebilirlik planlaması',
      ],
      idealFor: [
        'Konut siteleri ve kapalı yerleşimler',
        'Oteller ve kurumsal kampüsler',
        'Perakende meydanları ve karma projeler',
      ],
    ),
    ServiceItem(
      id: 'leasing-support',
      title: 'Kiralama Destek Hizmetleri',
      shortTitle: 'Kiralama\nDesteği',
      category: ServiceCategory.advisory,
      summary:
          'Sorunsuz ve verimli kiralama süreçleri için ünite hazırlığı, kiracı koordinasyonu ve teslim operasyon desteği.',
      fullDescription:
          'İnşaat, kiralama ve günlük operasyon arasındaki bağı kurarak üniteleri gösterime hazırlar, eksiklik listelerini yönetir ve kiracı taşınma/teslim süreçlerini koordine ederiz.',
      icon: Icons.key_outlined,
      slaLabel: 'Ünite Hazırlığı ve Teslim',
      deliverables: [
        'Kiralama öncesi ünite hazırlığı ve eksik takibi',
        'Yapılandırılmış giriş / çıkış kontrol listeleri',
        'İç dekorasyon denetimi ve saha erişim koordinasyonu',
        'Sayaç ve anahtar teslim dokümantasyonu',
        'Sürekli kiracı operasyonel iletişimi',
      ],
      idealFor: [
        'Gayrimenkul geliştiricileri ve yatırımcılar',
        'Ticari binalar ve ofis kompleksleri',
        'Perakende ve karma kullanımlı projeler',
      ],
    ),
    ServiceItem(
      id: 'engineering-maintenance',
      title: 'Mühendislik ve Bakım',
      shortTitle: 'Mühendislik\nve Bakım',
      category: ServiceCategory.advisory,
      summary:
          'Güvenlik, performans ve kesintisiz operasyon için binalar ve MEP sistemlerine yönelik önleyici ve hızlı bakım.',
      fullDescription:
          'HVAC, elektrik, tesisat, yangın güvenliği ve yapı sistemlerini kapsayan planlı önleyici bakım (PPM) ve hızlı arıza müdahalesiyle kritik altyapınızı koruyun.',
      icon: Icons.engineering_outlined,
      slaLabel: '7/24 Önleyici ve Hızlı Müdahale',
      deliverables: [
        'Planlı Önleyici Bakım (PPM) takvimleri',
        'HVAC, elektrik ve tesisat (MEP) teşhisi',
        'Varlık ömrü ve yedek parça stok takibi',
        'Acil arıza müdahalesi ve kök neden raporlaması',
        'Güvenlik denetimleri ve mevzuata uygunluk',
      ],
      idealFor: [
        'Ticari binalar ve ofis kompleksleri',
        'Konaklama ve sağlık tesisleri',
        'Konut siteleri ve kapalı yerleşimler',
      ],
    ),
    ServiceItem(
      id: 'property-consulting',
      title: 'Mülk Yönetimi Danışmanlığı',
      shortTitle: 'Mülk\nDanışmanlığı',
      category: ServiceCategory.advisory,
      summary:
          'Operasyonları yapılandırmak, ekipleri yönetmek ve mülk performansı ile varlık değerini optimize etmek için profesyonel danışmanlık.',
      fullDescription:
          'Mülk sahipleri ve geliştiricilerin KPI çerçeveleri, tedarikçi yönetimi, işletme bütçeleri ve standart operasyon prosedürleri (SOP) kurmasına yardımcı olan stratejik danışmanlık.',
      icon: Icons.insights_rounded,
      slaLabel: 'Danışmanlık ve Sözleşmeli Hizmet',
      deliverables: [
        'Tesis yönetim modeli ve SOP dokümantasyonu',
        'Aidat / işletme bütçesi ve maliyet optimizasyonu',
        'Tedarikçi seçimi, ihale ve SLA yönetimi',
        'Ekip yapısı, eğitim ve KPI panoları',
        'Açılış öncesi operasyonel hazırlık planlaması',
      ],
      idealFor: [
        'Gayrimenkul geliştiricileri ve yatırımcılar',
        'Çok lokasyonlu karma portföyler',
        'Ticari ve konut site yönetimleri',
      ],
    ),
  ];

  static const List<PropertySector> _sectorsTr = [
    PropertySector(
      id: 'residential',
      title: 'Konut siteleri ve kapalı yerleşimler',
      shortLabel: 'Konut\nSiteleri',
      description:
          'Sakinlerin konforunu artıran ve yaşam standartlarını koruyan entegre günlük bakım, peyzaj, sertifikalı haşere koruması ve hızlı mühendislik.',
      icon: Icons.villa_outlined,
      recommendedServiceIds: [
        'landscape-outdoor',
        'pest-control',
        'engineering-maintenance',
      ],
      highlights: [
        'Ortak alan hijyeni ve bakımlı yeşil alanlar',
        'Önleyici MEP ve altyapı güvenilirliği',
        'Aile dostu ve güvenli haşere önleme',
      ],
    ),
    PropertySector(
      id: 'commercial',
      title: 'Ticari binalar ve ofis kompleksleri',
      shortLabel: 'Ticari\nBinalar',
      description:
          'Kurumsal kiracılar için tasarlanmış kesintisiz bina performansı, kusursuz çalışma alanları ve şeffaf operasyon raporlaması.',
      icon: Icons.apartment_rounded,
      recommendedServiceIds: [
        'commercial-cleaning',
        'engineering-maintenance',
        'leasing-support',
      ],
      highlights: [
        'Mesai sonrası ofis ve lobi temizlik programları',
        '7/24 MEP sürekliliği ve HVAC verimliliği',
        'Sorunsuz kiracı tadilat ve teslim desteği',
      ],
    ),
    PropertySector(
      id: 'hospitality',
      title: 'Konaklama ve sağlık tesisleri',
      shortLabel: 'Konaklama ve\nSağlık',
      description:
          'Temizlik ve güvenilirliğin kritik olduğu tesislerde sıkı hijyen protokolleri, özenli uygulama ve sertifikalı güvenlik standartları.',
      icon: Icons.local_hospital_outlined,
      recommendedServiceIds: [
        'deep-cleaning',
        'pest-control',
        'engineering-maintenance',
      ],
      highlights: [
        'Yüksek standartlı dezenfeksiyon ve derin hijyen',
        'Denetlenebilir haşeresiz güvenlik uyumluluğu',
        'Kesintisiz bina sistemleri bakımı',
      ],
    ),
    PropertySector(
      id: 'retail',
      title: 'Perakende ve karma kullanımlı projeler',
      shortLabel: 'Perakende ve\nKarma',
      description:
          'Tek ve net bir operasyon sistemi altında yoğun yaya trafiği yönetimi, dış meydan bakımı ve çoklu kiracı koordinasyonu.',
      icon: Icons.storefront_outlined,
      recommendedServiceIds: [
        'commercial-cleaning',
        'landscape-outdoor',
        'leasing-support',
      ],
      highlights: [
        'Yoğun alanlarda kesintisiz koridor ve cephe bakımı',
        'Çekici dış meydanlar ve yürüyüş yolları',
        'Hızlı mağaza devir ve koordinasyonu',
      ],
    ),
    PropertySector(
      id: 'developers',
      title: 'Gayrimenkul geliştiricileri ve yatırımcılar',
      shortLabel: 'Geliştirici ve\nYatırımcılar',
      description:
          'Açılış öncesi danışmanlıktan inşaat sonrası derin temizliğe, teslim hazırlığına ve uzun vadeli portföy değeri korumaya kadar varlık yönetimi yaklaşımı.',
      icon: Icons.domain_verification_outlined,
      recommendedServiceIds: [
        'property-consulting',
        'deep-cleaning',
        'leasing-support',
      ],
      highlights: [
        'Operasyonel yapılandırma ve SOP geliştirme',
        'İnşaat sonrası teslim detay temizliği',
        'Maliyet optimizasyonu ve net KPI raporları',
      ],
    ),
  ];

  static const List<RegionalOffice> _regionsTr = [
    RegionalOffice(
      country: 'Egypt',
      role: 'Ana Merkez ve Pazar Uzmanlığı',
      description:
          'Konut, ticari ve karma projeleri destekleyen yerleşik hizmet ağlarıyla Mısır gayrimenkul ve tesis yönetimi pazarına dair derin uzmanlık.',
      coverageCities: 'Kahire • Yeni Kahire • Giza • İskenderiye • Kuzey Sahil',
      badgeText: 'ANA PAZAR',
    ),
    RegionalOffice(
      country: 'Turkey',
      role: 'Bölgesel Operasyon Ağı',
      description:
          'Düzenli mülk bakımı, mühendislik ve danışmanlık çözümleri sunan uluslararası standartlar ve güvenilir uzman iş ortakları.',
      coverageCities: 'İstanbul • Bölgesel Ticaret Merkezleri',
      badgeText: 'BÖLGESEL',
    ),
    RegionalOffice(
      country: 'Syria',
      role: 'Genişleyen Hizmet Varlığı',
      description:
          'Clear Zone’un düzenli sistemlerini, önleyici bakım kültürünü ve güvenilir tedarikçi ortaklıklarını büyüyen portföylere taşıyoruz.',
      coverageCities: 'Büyük Kentsel ve Ticari Merkezler',
      badgeText: 'BÖLGESEL',
    ),
  ];
}
