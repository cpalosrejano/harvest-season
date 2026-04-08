import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ScrollableMonthChips extends StatefulWidget {
  final Function(int month) onMonthChanged;
  final int selectedMonth;

  const ScrollableMonthChips({super.key, required this.onMonthChanged, required this.selectedMonth});

  @override
  State<ScrollableMonthChips> createState() => _ScrollableMonthChipsState();
}

class _ScrollableMonthChipsState extends State<ScrollableMonthChips> {

  List<String> _months = [];
  late int _selectedMonth;
  late List<GlobalKey> _itemKeys;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _months = _getMonthsNames(Localizations.localeOf(context).languageCode);
      _itemKeys = List.generate(_months.length, (index) => GlobalKey());
      _selectedMonth = widget.selectedMonth - 1;
      _onMonthSelected();
    });
  }

  void _onMonthSelected() {
    // scroll to selected month
    final context = _itemKeys[_selectedMonth].currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        alignment: 0.5,
      );
    }
  }

  List<String> _getMonthsNames(String locale) {
    final List<String> months = [];
    for (int month = 1; month <= 12; month++) {
      final date = DateTime(2026, month, 1);
      final monthName = DateFormat.MMMM(locale).format(date);
      final capitalizedName = "${monthName[0].toUpperCase()}${monthName.substring(1)}";
      months.add(capitalizedName);
    }
    return months;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: SizedBox(
        height: 48,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16), 
          itemCount: _months.length,
          separatorBuilder: (context, index) => const SizedBox(width: 12),
          itemBuilder: (context, index) {
            final isSelected = index == _selectedMonth;
            return ChoiceChip(
              label: Text(_months[index]),
              key: _itemKeys[index],
              selected: isSelected,
              showCheckmark: false,
              onSelected: (_) {
                setState(() {
                  _selectedMonth = index;
                });
                _onMonthSelected();
                widget.onMonthChanged(index+1);
              },
            );
          },
        ),
      ),
    );
  }
}