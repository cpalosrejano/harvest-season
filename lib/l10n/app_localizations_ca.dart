// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Catalan Valencian (`ca`).
class AppLocalizationsCa extends AppLocalizations {
  AppLocalizationsCa([String locale = 'ca']) : super(locale);

  @override
  String get appTitle => 'Collita de temporada';

  @override
  String get searchHint => 'Cerca fruita o verdura...';

  @override
  String get fruits => 'Fruita';

  @override
  String get vegetables => 'Verdura';

  @override
  String get allYear => 'Tot l\'any';

  @override
  String get noResults => 'No s\'han trobat productes';

  @override
  String noResultsForSearch(String query) {
    return 'No hem trobat res que coincideixi amb $query.';
  }

  @override
  String get noResultsForMonth =>
      'Sembla que no hi ha productes de temporada per a aquest mes.';

  @override
  String get errorFilteringByMonth =>
      'Error en filtrar els productes per mes.\nToca per tornar-ho a intentar.';

  @override
  String get errorFilteringByText =>
      'Error en filtrar els productes per text.\nToca per tornar-ho a intentar.';

  @override
  String get errorSynchronizing =>
      'Error en sincronitzar les dades amb el servidor.\nToca per tornar-ho a intentar.';

  @override
  String get errorOccurred => 'S\'ha produït un error.';

  @override
  String get warningOfflineMode =>
      'Estàs en mode fora de línia. Les dades poden no estar actualitzades.';
}
