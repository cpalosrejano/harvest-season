// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Harvest season';

  @override
  String get searchHint => 'Search fruit or vegetable...';

  @override
  String get fruits => 'Fruit';

  @override
  String get vegetables => 'Vegetable';

  @override
  String get allYear => 'All year';

  @override
  String get noResults => 'No products found';

  @override
  String noResultsForSearch(String query) {
    return 'We couldn\'t find anything matching $query.';
  }

  @override
  String get noResultsForMonth =>
      'It seems there are no seasonal products for this month.';

  @override
  String get errorFilteringByMonth =>
      'An error occurred while filtering products by month.\nTap to retry.';

  @override
  String get errorFilteringByText =>
      'An error occurred while filtering products by text.\nTap to retry.';

  @override
  String get errorSynchronizing =>
      'An error occurred while synchronizing data.\nTap to retry.';

  @override
  String get errorOccurred => 'An error occurred.';

  @override
  String get warningOfflineMode =>
      'You are in offline mode. Data may not be up to date.';
}
