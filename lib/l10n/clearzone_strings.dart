import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import '../domain/models/consultation_request.dart';
import '../domain/models/service_item.dart';
import '../ui/features/shell/view_models/app_shell_view_model.dart';
import 'app_language.dart';

class ClearzoneStrings {
  const ClearzoneStrings._(this.language);

  final AppLanguage language;

  static ClearzoneStrings of(BuildContext context) {
    final locale = Localizations.localeOf(context);
    return forLanguage(AppLanguage.fromCode(locale.languageCode));
  }

  static ClearzoneStrings forLanguage(AppLanguage language) =>
      ClearzoneStrings._(language);

  bool get isArabic => language == AppLanguage.ar;

  String _t({
    required String en,
    required String ar,
    required String tr,
  }) =>
      switch (language) {
        AppLanguage.en => en,
        AppLanguage.ar => ar,
        AppLanguage.tr => tr,
      };

  // Typography helpers: Cairo for Arabic (never breaks ligatures!),
  // Montserrat + Inter for English & Turkish (full Turkish diacritics support).
  TextStyle displayStyle({
    double? fontSize,
    FontWeight? fontWeight,
    double? letterSpacing,
    double? height,
    Color? color,
  }) {
    if (isArabic) {
      return GoogleFonts.cairo(
        fontSize: fontSize,
        fontWeight: fontWeight ?? FontWeight.w600,
        letterSpacing: 0,
        height: height != null ? height + 0.08 : null,
        color: color,
      );
    }
    return GoogleFonts.montserrat(
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: letterSpacing,
      height: height,
      color: color,
    );
  }

  TextStyle bodyStyle({
    double? fontSize,
    FontWeight? fontWeight,
    double? letterSpacing,
    double? height,
    Color? color,
  }) {
    if (isArabic) {
      return GoogleFonts.cairo(
        fontSize: fontSize,
        fontWeight: fontWeight,
        letterSpacing: 0,
        height: height,
        color: color,
      );
    }
    return GoogleFonts.inter(
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: letterSpacing,
      height: height,
      color: color,
    );
  }

  String maybeUpper(String text) => isArabic ? text : text.toUpperCase();

  // Brand & Core Taglines
  String get appTitle => _t(
        en: 'Clearzone — Clear as Crystal',
        ar: 'كلير زون — صافية كالكريستال',
        tr: 'Clearzone — Kristal Kadar Net',
      );

  String get brandDisplayName => _t(
        en: 'Clear Zone',
        ar: 'كلير زون',
        tr: 'Clear Zone',
      );

  String get tagline => _t(
        en: 'CLEAR AS CRYSTAL',
        ar: 'صافية كالكريستال',
        tr: 'KRİSTAL KADAR NET',
      );

  String get subTagline => _t(
        en: 'PROFESSIONAL FACILITY MANAGEMENT SOLUTIONS',
        ar: 'حلول احترافية لإدارة المرافق والمنشآت',
        tr: 'PROFESYONEL TESİS YÖNETİMİ ÇÖZÜMLERİ',
      );

  String get regionsSummary => _t(
        en: 'Egypt • Turkey • Syria',
        ar: 'مصر • تركيا • سوريا',
        tr: 'Mısır • Türkiye • Suriye',
      );

  String get heroDescription => _t(
        en: 'Transforming complex building operations into smooth, organized, and reliable systems across Egypt, Turkey, and Syria.',
        ar: 'نحوّل عمليات المباني المعقّدة إلى أنظمة سلسة ومنظمة وموثوقة في مصر وتركيا وسوريا.',
        tr: 'Mısır, Türkiye ve Suriye genelinde karmaşık bina operasyonlarını düzenli, akıcı ve güvenilir sistemlere dönüştürüyoruz.',
      );

  // Navigation & Shell
  String tabLabel(AppTab tab) => switch (tab) {
        AppTab.home => _t(en: 'Home', ar: 'الرئيسية', tr: 'Ana Sayfa'),
        AppTab.services => _t(en: 'Services', ar: 'الخدمات', tr: 'Hizmetler'),
        AppTab.sectors => _t(en: 'Sectors', ar: 'القطاعات', tr: 'Sektörler'),
        AppTab.requests => _t(en: 'Requests', ar: 'الطلبات', tr: 'Talepler'),
        AppTab.contact => _t(en: 'Contact', ar: 'تواصل', tr: 'İletişim'),
      };

  String get consultShort =>
      _t(en: 'Consult', ar: 'استشارة', tr: 'Danış');

  String get requestConsultation => _t(
        en: 'Request a Consultation',
        ar: 'اطلب استشارة',
        tr: 'Danışmanlık Talep Et',
      );

  String get contactUsToday => _t(
        en: 'Contact Us Today',
        ar: 'تواصل معنا اليوم',
        tr: 'Bugün İletişime Geçin',
      );

  String get regionalPresence => _t(
        en: 'REGIONAL PRESENCE',
        ar: 'التواجد الإقليمي',
        tr: 'BÖLGESEL VARLIK',
      );

  String get languageLabel => _t(
        en: 'Language',
        ar: 'اللغة',
        tr: 'Dil',
      );

  // About Us
  String get aboutHeadline =>
      _t(en: 'ABOUT US', ar: 'من نحن', tr: 'HAKKIMIZDA');

  String get aboutSubheading => _t(
        en: 'A Trusted Partner in Facility Management',
        ar: 'شريك موثوق في إدارة المرافق والمنشآت',
        tr: 'Tesis Yönetiminde Güvenilir İş Ortağı',
      );

  String get aboutBody1 => _t(
        en: 'Clear Zone is a specialized facility and property management company delivering professional services across Egypt, Turkey, and Syria.',
        ar: 'كلير زون هي شركة متخصصة في إدارة المرافق والعقارات تقدّم خدمات احترافية في مصر وتركيا وسوريا.',
        tr: 'Clear Zone, Mısır, Türkiye ve Suriye genelinde profesyonel hizmetler sunan uzman bir tesis ve mülk yönetimi şirketidir.',
      );

  String get aboutBody2 => _t(
        en: 'We transform complex building operations into smooth, organized, and reliable systems – helping property owners and developers achieve higher efficiency, better performance, and long-term asset value.',
        ar: 'نحوّل عمليات تشغيل المباني المعقّدة إلى أنظمة سلسة ومنظمة وموثوقة، لمساعدة ملّاك العقارات والمطورين على تحقيق كفاءة أعلى وأداء أفضل وقيمة طويلة الأمد للأصول.',
        tr: 'Karmaşık bina operasyonlarını düzenli ve güvenilir sistemlere dönüştürerek mülk sahipleri ve geliştiricilerin daha yüksek verimlilik, performans ve uzun vadeli varlık değeri elde etmesine yardımcı oluyoruz.',
      );

  String get aboutBody3 => _t(
        en: 'With regional expertise and strong professional networks, we provide integrated solutions designed to keep properties running clearly, safely, and effectively.',
        ar: 'بفضل خبرتنا الإقليمية وشبكاتنا المهنية القوية، نوفّر حلولاً متكاملة مصمّمة للحفاظ على تشغيل العقارات بوضوح وأمان وكفاءة.',
        tr: 'Bölgesel uzmanlığımız ve güçlü profesyonel ağlarımızla mülklerin net, güvenli ve verimli şekilde çalışmasını sağlayan entegre çözümler sunuyoruz.',
      );

  // Home Sections
  String get whatWeDo =>
      _t(en: 'What We Do', ar: 'ماذا نقدّم', tr: 'Neler Yapıyoruz');

  String get whatWeDoSubtitle => _t(
        en: 'Comprehensive Services Under One Clear System',
        ar: 'خدمات شاملة ضمن نظام واحد واضح',
        tr: 'Tek ve Net Bir Sistem Altında Kapsamlı Hizmetler',
      );

  String get allSeven =>
      _t(en: 'All 7', ar: 'الكل (7)', tr: 'Tümü (7)');

  String get exploreScope =>
      _t(en: 'Explore scope', ar: 'عرض التفاصيل', tr: 'Detayları incele');

  String get viewDeliverables =>
      _t(en: 'View deliverables', ar: 'عرض نطاق العمل', tr: 'Kapsamı görüntüle');

  String get promiseHeadline =>
      _t(en: 'OUR PROMISE', ar: 'وعدنا', tr: 'SÖZÜMÜZ');

  String get promiseTagline => _t(
        en: 'Clear Solutions. Reliable Performance.',
        ar: 'حلول واضحة. أداء موثوق.',
        tr: 'Net Çözümler. Güvenilir Performans.',
      );

  String get promiseStatement => _t(
        en: 'AT CLEAR ZONE, WE BELIEVE THAT WELL-MANAGED PROPERTIES CREATE BETTER EXPERIENCES.',
        ar: 'في كلير زون، نؤمن أن العقارات المدارة بكفاءة تصنع تجارب أفضل للجميع.',
        tr: 'CLEAR ZONE OLARAK İYİ YÖNETİLEN MÜLKLERİN DAHA İYİ DENEYİMLER YARATTIĞINA İNANIYORUZ.',
      );

  String get promiseClosing => _t(
        en: 'WE DON’T JUST COMPLETE TASKS – WE MANAGE ASSETS WITH CLARITY AND RESPONSIBILITY.',
        ar: 'نحن لا ننجز المهام فحسب – بل ندير الأصول بوضوح ومسؤولية.',
        tr: 'SADECE GÖREVLERİ TAMAMLAMIYORUZ – VARLIKLARI NETLİK VE SORUMLULUKLA YÖNETİYORUZ.',
      );

  List<String> get promisePillars => switch (language) {
        AppLanguage.en => const [
            'Operational transparency',
            'Professional standards',
            'Long-term partnerships',
            'Preventive maintenance',
            'Smart management systems',
          ],
        AppLanguage.ar => const [
            'شفافية تشغيلية كاملة',
            'معايير مهنية عالية',
            'شراكات طويلة الأمد',
            'صيانة وقائية منتظمة',
            'أنظمة إدارة ذكية',
          ],
        AppLanguage.tr => const [
            'Operasyonel şeffaflık',
            'Profesyonel standartlar',
            'Uzun vadeli iş ortaklıkları',
            'Önleyici bakım',
            'Akıllı yönetim sistemleri',
          ],
      };

  String get whyHeadline =>
      _t(en: 'WHY CLEAR ZONE', ar: 'لماذا كلير زون', tr: 'NEDEN CLEAR ZONE');

  String get whyTagline =>
      _t(en: 'The Clear Advantage', ar: 'الميزة الواضحة', tr: 'Net Avantaj');

  String get whyStatement => _t(
        en: 'WE BUILD LONG-TERM RELATIONSHIPS BASED ON TRUST, MEASURABLE PERFORMANCE, AND PROFESSIONAL EXCELLENCE.',
        ar: 'نبني علاقات طويلة الأمد قائمة على الثقة والأداء القابل للقياس والتميّز المهني.',
        tr: 'GÜVEN, ÖLÇÜLEBİLİR PERFORMANS VE PROFESYONEL MÜKEMMELLİĞE DAYALI UZUN VADELİ İLİŞKİLER KURUYORUZ.',
      );

  List<String> get whyAdvantages => switch (language) {
        AppLanguage.en => const [
            'Regional experience across multiple markets',
            'A strong and reliable network of service providers',
            'Fully integrated solutions from planning to operation',
            'An asset-management mindset',
            'Deep understanding of the Egyptian market',
          ],
        AppLanguage.ar => const [
            'خبرة إقليمية في أسواق متعددة',
            'شبكة قوية وموثوقة من مزودي الخدمات',
            'حلول متكاملة من التخطيط وحتى التشغيل',
            'عقلية احترافية في إدارة الأصول',
            'فهم عميق للسوق المصري',
          ],
        AppLanguage.tr => const [
            'Birden fazla pazarda bölgesel deneyim',
            'Güçlü ve güvenilir hizmet sağlayıcı ağı',
            'Planlamadan operasyona tam entegre çözümler',
            'Varlık yönetimi odaklı yaklaşım',
            'Mısır pazarına dair derin bilgi birikimi',
          ],
      };

  String get explorePropertySectors => _t(
        en: 'Explore Property Sectors',
        ar: 'استكشف قطاعات العقارات',
        tr: 'Mülk Sektörlerini İncele',
      );

  String get ctaHeadline => _t(
        en: 'Ready to Bring Clarity to Your Property?',
        ar: 'هل أنت مستعد لجلب الوضوح إلى عقارك؟',
        tr: 'Mülkünüze Netlik Kazandırmaya Hazır mısınız?',
      );

  String get ctaBody => _t(
        en: 'Whether you need full facility management or specialized services, our team is ready to support you with smart, efficient, and professional solutions.',
        ar: 'سواء كنت بحاجة إلى إدارة مرافق متكاملة أو خدمات متخصصة، فريقنا جاهز لدعمك بحلول ذكية وفعّالة واحترافية.',
        tr: 'İster kapsamlı tesis yönetimi ister uzman hizmetlere ihtiyacınız olsun, ekibimiz akıllı, verimli ve profesyonel çözümlerle yanınızda.',
      );

  // Services Screen
  String get servicesScreenTitle => _t(
        en: 'Facility Services',
        ar: 'خدمات إدارة المرافق',
        tr: 'Tesis Yönetimi Hizmetleri',
      );

  String get servicesScreenSubtitle => _t(
        en: 'Comprehensive Services Under One Clear System — Tap any service to inspect scope, deliverables, and SLA.',
        ar: 'خدمات شاملة ضمن نظام واحد واضح — اضغط على أي خدمة لاستعراض نطاق العمل والتفاصيل.',
        tr: 'Tek ve Net Bir Sistem Altında Kapsamlı Hizmetler — Kapsamı ve detayları görmek için bir hizmete dokunun.',
      );

  String get searchHint => _t(
        en: 'Search cleaning, MEP, pest control, consulting...',
        ar: 'ابحث عن التنظيف، الصيانة، مكافحة الآفات، الاستشارات...',
        tr: 'Temizlik, MEP, haşere kontrolü, danışmanlık ara...',
      );

  String get noMatchingServices => _t(
        en: 'No matching services found.',
        ar: 'لم يتم العثور على خدمات مطابقة.',
        tr: 'Eşleşen hizmet bulunamadı.',
      );

  String get clearFilters =>
      _t(en: 'Clear Filters', ar: 'مسح الفلاتر', tr: 'Filtreleri Temizle');

  String get scopeAndDeliverables => _t(
        en: 'SCOPE & DELIVERABLES',
        ar: 'نطاق العمل والمخرجات',
        tr: 'KAPSAM VE TESLİMATLAR',
      );

  String get idealForLabel =>
      _t(en: 'IDEAL FOR', ar: 'مناسب لـ', tr: 'İDEAL ALANLAR');

  String get requestThisService => _t(
        en: 'Request This Service',
        ar: 'اطلب هذه الخدمة',
        tr: 'Bu Hizmeti Talep Et',
      );

  String categoryLabel(ServiceCategory category) => switch (category) {
        ServiceCategory.all =>
          _t(en: 'All Services', ar: 'جميع الخدمات', tr: 'Tüm Hizmetler'),
        ServiceCategory.cleaning =>
          _t(en: 'Cleaning', ar: 'التنظيف', tr: 'Temizlik'),
        ServiceCategory.protection => _t(
            en: 'Protection & Outdoors',
            ar: 'الحماية والمساحات الخارجية',
            tr: 'Koruma ve Dış Alan',
          ),
        ServiceCategory.advisory => _t(
            en: 'Operations & Advisory',
            ar: 'التشغيل والاستشارات',
            tr: 'Operasyon ve Danışmanlık',
          ),
      };

  // Sectors Screen
  String get sectorsBannerTitle => _t(
        en: 'Tailored Solutions for Every Property Type',
        ar: 'حلول مصمّمة خصيصاً لكل نوع عقار',
        tr: 'Her Mülk Tipine Özel Çözümler',
      );

  String get sectorsBannerSubtitle => _t(
        en: 'We proudly support a wide range of clients, including',
        ar: 'نفخر بدعم مجموعة واسعة من العملاء، من بينهم',
        tr: 'Aşağıdakiler dahil geniş bir müşteri yelpazesini destekliyoruz',
      );

  String get selectSectorPrompt => _t(
        en: 'SELECT A PROPERTY SECTOR',
        ar: 'اختر قطاع العقار',
        tr: 'BİR MÜLK SEKTÖRÜ SEÇİN',
      );

  String get tailoredProgram =>
      _t(en: 'TAILORED PROGRAM', ar: 'برنامج مخصص', tr: 'ÖZEL PROGRAM');

  String get keyOperationalFocus => _t(
        en: 'KEY OPERATIONAL FOCUS',
        ar: 'التركيز التشغيلي الرئيسي',
        tr: 'TEMEL OPERASYONEL ODAK',
      );

  String get recommendedServices => _t(
        en: 'RECOMMENDED CLEAR ZONE SERVICES',
        ar: 'الخدمات المقترحة من كلير زون',
        tr: 'ÖNERİLEN CLEAR ZONE HİZMETLERİ',
      );

  String get requestTailoredProposal => _t(
        en: 'Request Tailored Proposal',
        ar: 'اطلب عرضاً مخصصاً',
        tr: 'Özel Teklif Talep Et',
      );

  String get sectorsClosingStatement => _t(
        en: 'No matter the size or complexity, Clear Zone delivers structured and dependable facility management solutions',
        ar: 'مهما كان حجم العقار أو تعقيده، تقدّم كلير زون حلول إدارة مرافق منظمة وموثوقة',
        tr: 'Büyüklük veya karmaşıklık ne olursa olsun Clear Zone, düzenli ve güvenilir tesis yönetimi çözümleri sunar',
      );

  // Requests Screen
  String get requestsTitle => _t(
        en: 'Request a Consultation',
        ar: 'اطلب استشارة',
        tr: 'Danışmanlık Talep Et',
      );

  String get requestsSubtitle => _t(
        en: 'Submit your facility requirements and track requests locally on this device.',
        ar: 'أرسل متطلبات منشأتك وتابع الطلبات المحفوظة محلياً على هذا الجهاز.',
        tr: 'Tesis ihtiyaçlarınızı iletin ve taleplerinizi bu cihazda yerel olarak takip edin.',
      );

  String get newBriefLabel => _t(
        en: 'NEW CONSULTATION BRIEF',
        ar: 'ملخص استشارة جديد',
        tr: 'YENİ DANIŞMANLIK FORMU',
      );

  String get fieldNameLabel => _t(
        en: 'Full Name / Organization *',
        ar: 'الاسم الكامل / الجهة *',
        tr: 'Ad Soyad / Kurum *',
      );

  String get fieldNameHint => _t(
        en: 'e.g. Horizon Towers Management',
        ar: 'مثال: إدارة أبراج هورايزون',
        tr: 'örn. Horizon Kuleleri Yönetimi',
      );

  String get fieldEmailLabel =>
      _t(en: 'Email *', ar: 'البريد الإلكتروني *', tr: 'E-posta *');

  String get fieldPhoneLabel =>
      _t(en: 'Phone *', ar: 'رقم الهاتف *', tr: 'Telefon *');

  String get fieldCountryLabel =>
      _t(en: 'Country / Region', ar: 'الدولة / المنطقة', tr: 'Ülke / Bölge');

  String get fieldPropertyTypeLabel =>
      _t(en: 'Property Type', ar: 'نوع العقار', tr: 'Mülk Tipi');

  String get fieldSizeLabel => _t(
        en: 'Approx. Size (sqm)',
        ar: 'المساحة التقريبية (م²)',
        tr: 'Yaklaşık Alan (m²)',
      );

  String get fieldSizeHint =>
      _t(en: 'e.g. 12,000 sqm', ar: 'مثال: 12,000 م²', tr: 'örn. 12.000 m²');

  String get fieldDateLabel =>
      _t(en: 'Preferred Date', ar: 'الموعد المفضّل', tr: 'Tercih Edilen Tarih');

  String get fieldDateHint =>
      _t(en: 'e.g. Next Tuesday', ar: 'مثال: الثلاثاء القادم', tr: 'örn. Önümüzdeki Salı');

  String get fieldServicesLabel =>
      _t(en: 'SERVICES NEEDED *', ar: 'الخدمات المطلوبة *', tr: 'İHTİYAÇ DUYULAN HİZMETLER *');

  String get fieldNotesLabel =>
      _t(en: 'Operational Notes', ar: 'ملاحظات تشغيلية', tr: 'Operasyonel Notlar');

  String get fieldNotesHint => _t(
        en: 'Share site specifics, handover timeline, or current challenges...',
        ar: 'شارك تفاصيل الموقع أو جدول التسليم أو التحديات الحالية...',
        tr: 'Saha detaylarını, teslim takvimini veya mevcut ihtiyaçları paylaşın...',
      );

  String get requiredError =>
      _t(en: 'Required', ar: 'مطلوب', tr: 'Zorunlu');

  String get invalidEmailError =>
      _t(en: 'Invalid email', ar: 'بريد غير صالح', tr: 'Geçersiz e-posta');

  String get selectOneServiceSnackbar => _t(
        en: 'Please select at least one Clear Zone service.',
        ar: 'يرجى اختيار خدمة واحدة على الأقل من كلير زون.',
        tr: 'Lütfen en az bir Clear Zone hizmeti seçin.',
      );

  String get savingRequest =>
      _t(en: 'Saving Request...', ar: 'جارٍ حفظ الطلب...', tr: 'Talep Kaydediliyor...');

  String get submitRequest => _t(
        en: 'Submit Consultation Request',
        ar: 'إرسال طلب الاستشارة',
        tr: 'Danışmanlık Talebini Gönder',
      );

  String savedRequestMessage(String id, String email) => switch (language) {
        AppLanguage.en =>
          'Consultation $id saved locally! Our team can follow up via $email.',
        AppLanguage.ar =>
          'تم حفظ طلب الاستشارة $id محلياً! يمكنك التواصل عبر $email.',
        AppLanguage.tr =>
          '$id numaralı talep yerel olarak kaydedildi! $email üzerinden iletişime geçebilirsiniz.',
      };

  String yourRequestsHeader(int count) => switch (language) {
        AppLanguage.en => 'YOUR REQUESTS ($count)',
        AppLanguage.ar => 'طلباتك ($count)',
        AppLanguage.tr => 'TALEPLERİNİZ ($count)',
      };

  String get tapToUpdateStatus => _t(
        en: 'Tap badge to update status',
        ar: 'اضغط على الحالة لتحديثها',
        tr: 'Durumu değiştirmek için rozete dokunun',
      );

  String get noRequestsYet => _t(
        en: 'No consultation requests yet.',
        ar: 'لا توجد طلبات استشارة بعد.',
        tr: 'Henüz danışmanlık talebi yok.',
      );

  String get noRequestsHint => _t(
        en: 'Use the form to submit your first facility management brief.',
        ar: 'استخدم النموذج لإرسال أول طلب استشارة لإدارة المرافق.',
        tr: 'İlk tesis yönetimi talebinizi göndermek için formu kullanın.',
      );

  String get deleteTooltip =>
      _t(en: 'Delete request', ar: 'حذف الطلب', tr: 'Talebi sil');

  String areaLabel(String size, String date) => switch (language) {
        AppLanguage.en => 'Area: $size  •  Preferred: $date',
        AppLanguage.ar => 'المساحة: $size  •  الموعد: $date',
        AppLanguage.tr => 'Alan: $size  •  Tarih: $date',
      };

  String statusLabel(RequestStatus status) => switch (status) {
        RequestStatus.underReview =>
          _t(en: 'Under Review', ar: 'قيد المراجعة', tr: 'İncelemede'),
        RequestStatus.scheduled => _t(
            en: 'Site Visit Scheduled',
            ar: 'تم جدولة زيارة',
            tr: 'Ziyaret Planlandı',
          ),
        RequestStatus.proposalSent =>
          _t(en: 'Proposal Sent', ar: 'تم إرسال العرض', tr: 'Teklif Gönderildi'),
      };

  String countryName(String key) => switch (key) {
        'Egypt' => _t(en: 'Egypt', ar: 'مصر', tr: 'Mısır'),
        'Turkey' => _t(en: 'Turkey', ar: 'تركيا', tr: 'Türkiye'),
        'Syria' => _t(en: 'Syria', ar: 'سوريا', tr: 'Suriye'),
        _ => key,
      };

  // Contact Screen
  String get emailUsLabel =>
      _t(en: 'EMAIL US', ar: 'راسلنا عبر البريد', tr: 'BİZE E-POSTA GÖNDERİN');

  String get callUsLabel =>
      _t(en: 'CALL US', ar: 'اتصل بنا', tr: 'BİZİ ARAYIN');

  String get sendEmail =>
      _t(en: 'Send Email', ar: 'إرسال بريد', tr: 'E-posta Gönder');

  String get callNow =>
      _t(en: 'Call Now', ar: 'اتصل الآن', tr: 'Hemen Ara');

  String get copyTooltip => _t(en: 'Copy', ar: 'نسخ', tr: 'Kopyala');

  String copiedMessage(String value) => switch (language) {
        AppLanguage.en => 'Copied "$value" to clipboard.',
        AppLanguage.ar => 'تم نسخ "$value" إلى الحافظة.',
        AppLanguage.tr => '"$value" panoya kopyalandı.',
      };

  String get regionalCoverageTitle => _t(
        en: 'Regional Coverage',
        ar: 'التغطية الإقليمية',
        tr: 'Bölgesel Hizmet Ağı',
      );

  String get regionalCoverageSubtitle => _t(
        en: 'Delivering consistent, organized facility management across three key markets.',
        ar: 'نقدّم إدارة مرافق متسقة ومنظمة في ثلاثة أسواق رئيسية.',
        tr: 'Üç ana pazarda tutarlı ve düzenli tesis yönetimi sunuyoruz.',
      );

  String get coreMarketBadge =>
      _t(en: 'CORE MARKET', ar: 'السوق الرئيسي', tr: 'ANA PAZAR');

  String get regionalBadge =>
      _t(en: 'REGIONAL', ar: 'إقليمي', tr: 'BÖLGESEL');
}
