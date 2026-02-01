// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'تطبيق الطقس';

  @override
  String get home => 'الرئيسية';

  @override
  String get settings => 'الإعدادات';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get language => 'اللغة';

  @override
  String get theme => 'المظهر';

  @override
  String get lightMode => 'الوضع الفاتح';

  @override
  String get darkMode => 'الوضع الداكن';

  @override
  String get userName => 'جون دو';

  @override
  String get userEmail => 'john.doe@example.com';

  @override
  String get fetchData => 'جلب حالة الطقس';

  @override
  String get loading => 'جاري جلب بيانات الطقس...';

  @override
  String get error => 'حدث خطأ ما';

  @override
  String get noData => 'لا توجد بيانات للطقس';

  @override
  String get humidity => 'الرطوبة';

  @override
  String get windSpeed => 'سرعة الرياح';

  @override
  String get searchCity => 'ابحث عن مدينة';

  @override
  String get celsius => '°م';
}
