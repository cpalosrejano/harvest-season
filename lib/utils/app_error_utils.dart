import 'package:harvest/domain/models/app_error.dart';
import 'package:harvest/l10n/app_localizations.dart';

extension AppErrorExtension on AppError {
  String toLocalizedString(AppLocalizations l10n) {
    return switch (this) {
      AppError.filteringByMonth => l10n.errorFilteringByMonth,
      AppError.filteringByText => l10n.errorFilteringByText,
      AppError.synchronizating => l10n.errorSynchronizing,
    };
  }
}