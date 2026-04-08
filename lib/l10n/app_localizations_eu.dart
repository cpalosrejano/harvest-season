// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Basque (`eu`).
class AppLocalizationsEu extends AppLocalizations {
  AppLocalizationsEu([String locale = 'eu']) : super(locale);

  @override
  String get appTitle => 'Garai bakoitzeko uztak';

  @override
  String get searchHint => 'Bilatu fruta edo barazkia...';

  @override
  String get fruits => 'Fruta';

  @override
  String get vegetables => 'Barazkia';

  @override
  String get allYear => 'Urte osoan';

  @override
  String get noResults => 'Ez da produkturik aurkitu';

  @override
  String noResultsForSearch(String query) {
    return 'Ez dugu aurkitu $query-(r)ekin bat datorren ezer.';
  }

  @override
  String get noResultsForMonth =>
      'Badirudi hilabete honetan ez dagoela garaiko produkturik.';

  @override
  String get errorFilteringByMonth =>
      'Errore bat gertatu da produktuak hilabetez iragaztean.\nSakatu berriro saiatzeko.';

  @override
  String get errorFilteringByText =>
      'Errore bat gertatu da produktuak testuz iragaztean.\nSakatu berriro saiatzeko.';

  @override
  String get errorSynchronizing =>
      'Errore bat gertatu da datuak sinkronizatzean.\nSakatu berriro saiatzeko.';

  @override
  String get errorOccurred => 'Errore bat gertatu da.';

  @override
  String get warningOfflineMode =>
      'Lineaz kanpoko moduan zaude. Datuak ez daude eguneratuta egon daitezke.';
}
