// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Galician (`gl`).
class AppLocalizationsGl extends AppLocalizations {
  AppLocalizationsGl([String locale = 'gl']) : super(locale);

  @override
  String get appTitle => 'Colleita de tempada';

  @override
  String get searchHint => 'Busca froita ou verdura...';

  @override
  String get fruits => 'Froita';

  @override
  String get vegetables => 'Verdura';

  @override
  String get allYear => 'Todo o ano';

  @override
  String get noResults => 'Non se atoparon produtos';

  @override
  String noResultsForSearch(String query) {
    return 'Non atopamos nada que coincida con $query.';
  }

  @override
  String get noResultsForMonth =>
      'Parece que non hai produtos de tempada para este mes.';

  @override
  String get errorFilteringByMonth =>
      'Produciuse un erro ao filtrar os produtos por mes.\nPulsa para reintentar.';

  @override
  String get errorFilteringByText =>
      'Produciuse un erro ao filtrar os produtos por texto.\nPulsa para reintentar.';

  @override
  String get errorSynchronizing =>
      'Produciuse un erro ao sincronizar os datos.\nPulsa para reintentar.';

  @override
  String get errorOccurred => 'Produciuse un erro.';

  @override
  String get warningOfflineMode =>
      'Estás en modo fóra de liña. Os datos poden non estar actualizados.';
}
