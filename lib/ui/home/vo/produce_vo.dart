import 'package:harvest/domain/models/produce.dart';
import 'package:harvest/domain/models/produce_type.dart';
import 'package:harvest/l10n/app_localizations.dart';
import 'package:intl/intl.dart';

class ProduceVO {
  final String id;
  final String name;
  final ProduceType type;
  final List<int> months;
  final String imageUrl;

  const ProduceVO({
    required this.id,
    required this.name,
    required this.type,
    required this.months,
    required this.imageUrl,
  });

  factory ProduceVO.fromDomain(Produce domain) {
    return ProduceVO(
      id: domain.id,
      name: domain.name,
      type: domain.type,
      months: domain.harvestMonths,
      imageUrl: 'assets/images/${domain.imageUrl}',
    );
  }

  // --- HELPERS ---
  
  String getTypeLabel(AppLocalizations l10n) {
    return type == ProduceType.fruit ? l10n.fruits : l10n.vegetables;
  }

  String getMonthsLabel(AppLocalizations l10n, String languageCode) {
    if (months.length == 12) {
      return l10n.allYear;
    }

    return months.map((m) {
      final date = DateTime(2026, m, 1);
      final monthName = DateFormat.MMMM(languageCode).format(date);
      return "${monthName[0].toUpperCase()}${monthName.substring(1)}";
    }).join(', ');
  }

}