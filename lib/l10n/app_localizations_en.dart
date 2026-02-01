// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Weather App';

  @override
  String get home => 'Home';

  @override
  String get settings => 'Settings';

  @override
  String get profile => 'Profile';

  @override
  String get language => 'Language';

  @override
  String get theme => 'Theme';

  @override
  String get lightMode => 'Light Mode';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get userName => 'John Doe';

  @override
  String get userEmail => 'john.doe@example.com';

  @override
  String get fetchData => 'Fetch Weather';

  @override
  String get loading => 'Fetching weather data...';

  @override
  String get error => 'An error occurred';

  @override
  String get noData => 'No weather data found';

  @override
  String get humidity => 'Humidity';

  @override
  String get windSpeed => 'Wind Speed';

  @override
  String get searchCity => 'Search City';

  @override
  String get celsius => '°C';
}
