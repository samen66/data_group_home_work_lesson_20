/// Application-wide constants including company info, dimensions, and strings
class AppConstants {
  AppConstants._();

  // Company Information
  static const String companyName = 'Paradise';
  static const String companySlogan = 'Quality Furniture for Every Home';
  static const String companyDescription =
      'Paradise - ваш надежный партнер в мире качественной мебели в Алматы. '
      'Мы предлагаем широкий ассортимент стильной и комфортной мебели для дома и офиса. '
      'Наша команда профессионалов поможет вам создать идеальный интерьер, '
      'который будет радовать вас долгие годы.';

  // Contact Information
  static const String phoneNumber = '+7 (706) 610 91-17';
  static const String phoneNumberRaw = '+77066109117'; // For tel: links
  static const String address = 'Фариза Оңғарсынова көшесі, 68';
  static const String city = 'Алматы';
  static const String country = 'Казахстан';
  static const String fullAddress = '$address, $city, $country';

  // Working Hours
  static const String workingHoursWeekdays = 'Пн-Пт: 9:00-19:00';
  static const String workingHoursWeekends = 'Сб-Вс: 10:00-18:00';
  static const String workingHoursFull =
      '$workingHoursWeekdays\n$workingHoursWeekends';

  // Section Titles
  static const String heroTitle = companyName;
  static const String heroSubtitle = companySlogan;
  static const String aboutTitle = 'О нас';
  static const String aboutTitleEn = 'About Paradise';
  static const String productsTitle = 'Наши категории';
  static const String productsTitleEn = 'Our Categories';
  static const String whyChooseTitle = 'Почему Paradise?';
  static const String whyChooseTitleEn = 'Why Choose Paradise?';
  static const String galleryTitle = 'Галерея';
  static const String galleryTitleEn = 'Gallery';
  static const String contactTitle = 'Контакты';
  static const String contactTitleEn = 'Contact Us';

  // CTA Buttons
  static const String ctaViewCatalog = 'Посмотреть каталог';
  static const String ctaContact = 'Связаться';

  // Product Categories
  static const String categoryChairs = 'Стулья';
  static const String categoryTables = 'Столы';
  static const String categorySofas = 'Диваны';
  static const String categoryWardrobes = 'Шкафы';
  static const String categoryKitchens = 'Кухни';
  static const String categoryBeds = 'Кровати';
  static const String categoryDecor = 'Декор';

  // Why Choose Us Features
  static const String featureQualityTitle = 'Качество';
  static const String featureQualityDesc =
      'Премиум материалы и мастерство в каждой детали';
  static const String featureDeliveryTitle = 'Доставка';
  static const String featureDeliveryDesc =
      'Быстрая доставка по всему Алматы';
  static const String featureWarrantyTitle = 'Гарантия';
  static const String featureWarrantyDesc =
      'Расширенная гарантия на всю продукцию';
  static const String featureCustomTitle = 'Индивидуальный заказ';
  static const String featureCustomDesc =
      'Мебель по вашим размерам и предпочтениям';

  // Spacing & Dimensions
  static const double spacingXs = 4.0;
  static const double spacingS = 8.0;
  static const double spacingM = 16.0;
  static const double spacingL = 24.0;
  static const double spacingXl = 32.0;
  static const double spacingXxl = 48.0;
  static const double spacingXxxl = 64.0;

  // Border Radius
  static const double radiusS = 4.0;
  static const double radiusM = 8.0;
  static const double radiusL = 12.0;
  static const double radiusXl = 16.0;
  static const double radiusRound = 999.0;

  // Breakpoints
  static const double breakpointMobile = 600.0;
  static const double breakpointTablet = 1024.0;
  static const double breakpointDesktop = 1440.0;

  // Max Width
  static const double maxContentWidth = 1200.0;

  // Animation Durations
  static const Duration animationFast = Duration(milliseconds: 200);
  static const Duration animationNormal = Duration(milliseconds: 300);
  static const Duration animationSlow = Duration(milliseconds: 500);
}
