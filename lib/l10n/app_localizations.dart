import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ca.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_eu.dart';
import 'app_localizations_gl.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ca'),
    Locale('en'),
    Locale('es'),
    Locale('eu'),
    Locale('gl'),
  ];

  /// El nombre de la aplicación
  ///
  /// In es, this message translates to:
  /// **'Cosecha de temporada'**
  String get appTitle;

  /// No description provided for @searchHint.
  ///
  /// In es, this message translates to:
  /// **'Busca fruta o verdura...'**
  String get searchHint;

  /// No description provided for @fruits.
  ///
  /// In es, this message translates to:
  /// **'Fruta'**
  String get fruits;

  /// No description provided for @vegetables.
  ///
  /// In es, this message translates to:
  /// **'Verdura'**
  String get vegetables;

  /// No description provided for @allYear.
  ///
  /// In es, this message translates to:
  /// **'Todo el año'**
  String get allYear;

  /// No description provided for @noResults.
  ///
  /// In es, this message translates to:
  /// **'No se han encontrado productos'**
  String get noResults;

  /// Mensaje cuando la búsqueda no devuelve resultados
  ///
  /// In es, this message translates to:
  /// **'No hemos encontrado nada que coincida con {query}.'**
  String noResultsForSearch(String query);

  /// No description provided for @noResultsForMonth.
  ///
  /// In es, this message translates to:
  /// **'Parece que no hay productos de temporada para este mes.'**
  String get noResultsForMonth;

  /// No description provided for @errorFilteringByMonth.
  ///
  /// In es, this message translates to:
  /// **'Error al filtrar los productos por mes.\nPulsa para reintentar.'**
  String get errorFilteringByMonth;

  /// No description provided for @errorFilteringByText.
  ///
  /// In es, this message translates to:
  /// **'Error al filtrar los productos por texto.\nPulsa para reintentar.'**
  String get errorFilteringByText;

  /// No description provided for @errorSynchronizing.
  ///
  /// In es, this message translates to:
  /// **'Error al sincronizar los datos con el servidor.\nPulsa para reintentar.'**
  String get errorSynchronizing;

  /// No description provided for @errorOccurred.
  ///
  /// In es, this message translates to:
  /// **'Ha ocurrido un error.'**
  String get errorOccurred;

  /// No description provided for @warningOfflineMode.
  ///
  /// In es, this message translates to:
  /// **'Estás en modo sin conexión. Los datos pueden no estar actualizados.'**
  String get warningOfflineMode;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ca', 'en', 'es', 'eu', 'gl'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ca':
      return AppLocalizationsCa();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'eu':
      return AppLocalizationsEu();
    case 'gl':
      return AppLocalizationsGl();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
