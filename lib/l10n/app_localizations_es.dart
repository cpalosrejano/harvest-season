// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Cosecha de temporada';

  @override
  String get searchHint => 'Busca fruta o verdura...';

  @override
  String get fruits => 'Fruta';

  @override
  String get vegetables => 'Verdura';

  @override
  String get allYear => 'Todo el año';

  @override
  String get noResults => 'No se han encontrado productos';

  @override
  String noResultsForSearch(String query) {
    return 'No hemos encontrado nada que coincida con $query.';
  }

  @override
  String get noResultsForMonth =>
      'Parece que no hay productos de temporada para este mes.';

  @override
  String get errorFilteringByMonth =>
      'Error al filtrar los productos por mes.\nPulsa para reintentar.';

  @override
  String get errorFilteringByText =>
      'Error al filtrar los productos por texto.\nPulsa para reintentar.';

  @override
  String get errorSynchronizing =>
      'Error al sincronizar los datos con el servidor.\nPulsa para reintentar.';

  @override
  String get errorOccurred => 'Ha ocurrido un error.';

  @override
  String get warningOfflineMode =>
      'Estás en modo sin conexión. Los datos pueden no estar actualizados.';
}
