// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Aplicación Meteorológica';

  @override
  String get home => 'Inicio';

  @override
  String get settings => 'Configuración';

  @override
  String get profile => 'Perfil';

  @override
  String get language => 'Idioma';

  @override
  String get theme => 'Tema';

  @override
  String get lightMode => 'Modo Claro';

  @override
  String get darkMode => 'Modo Oscuro';

  @override
  String get userName => 'Juan Pérez';

  @override
  String get userEmail => 'juan.perez@example.com';

  @override
  String get fetchData => 'Obtener Clima';

  @override
  String get loading => 'Obteniendo datos meteorológicos...';

  @override
  String get error => 'Ocurrió un error';

  @override
  String get noData => 'No se encontraron datos meteorológicos';

  @override
  String get humidity => 'Humedad';

  @override
  String get windSpeed => 'Velocidad del Viento';

  @override
  String get searchCity => 'Buscar Ciudad';

  @override
  String get celsius => '°C';
}
