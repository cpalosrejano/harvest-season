import 'package:flutter/material.dart';
import 'package:harvest/di/di.dart';
import 'package:harvest/domain/models/app_error.dart';
import 'package:harvest/l10n/app_localizations.dart';
import 'package:harvest/ui/core/widgets/scrollable_month_chips.dart';
import 'package:harvest/ui/core/widgets/toolbar.dart';
import 'package:harvest/ui/home/home_viewmodel.dart';
import 'package:harvest/utils/app_error_utils.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final HomeViewmodel _viewmodel = getIt<HomeViewmodel>();

  // search variables
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _viewmodel.addListener(_onHomeStateChanged);
  }

  @override
  void dispose() {
    _viewmodel.removeListener(_onHomeStateChanged);
    _viewmodel.dispose();
    super.dispose();
  }

  void _onHomeStateChanged() {
    setState((){});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _harvestToolbar(),
      body: Column(children: [
        _harvestMonthChips(),
        _harvestBody(),
      ]),
    );
  }

  Widget _harvestBody() {
    final isLoading = _viewmodel.state.isLoading;
    final isSearching = _viewmodel.state.isSearching;
    final produces = _viewmodel.state.produces;
    final error = _viewmodel.state.error;

    if (isLoading) {
      return const Expanded(
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (error != null) {
      return Expanded(
        child: _buildErrorState(error),
      );
    }

    if (produces.isEmpty) {
      return Expanded(
        child: _buildEmptyState(),
      );
    }

    final l10n = AppLocalizations.of(context)!;
    final languageCode = Localizations.localeOf(context).languageCode;

    return Expanded(
      child: ListView.builder(
        itemCount: produces.length,
        itemBuilder: (context, index) {
          final produce = produces[index];
          return ListTile(
            title: Text(produce.name, style: TextStyle(fontSize: 18),),
            subtitle: Text((isSearching) 
              ? produce.getMonthsLabel(l10n, languageCode)
              : produce.getTypeLabel(l10n)
            ),
            leading: Image.asset(
              produce.imageUrl,
              width: 48,
              height: 48,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Padding(padding: EdgeInsetsGeometry.all(12), child: Icon(Icons.image_not_supported, size: 24));
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildErrorState(AppError error) {
  final l10n = AppLocalizations.of(context)!;

  return GestureDetector(
    onTap: () => _viewmodel.retrySync(),
    child: Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline_rounded, 
              size: 80,
              color: Colors.grey[300]
            ),
            const SizedBox(height: 16),
            Text(
              l10n.errorOccurred,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[700],
                ),
            ),
            const SizedBox(height: 12),
            Text(
                error.toLocalizedString(l10n),
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey[500], fontSize: 14),
              ),
          ],
        ),
      ),
    ),
  );
}

  Widget _buildEmptyState() {
    final l10n = AppLocalizations.of(context)!;
    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 80,
              color: Colors.grey[300],
            ),
            const SizedBox(height: 16),
            Text(
              l10n.noResults,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Text(
                _viewmodel.state.isSearching
                    ? l10n.noResultsForSearch(_viewmodel.state.searchText)
                    : l10n.noResultsForMonth,
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey[500]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _harvestMonthChips() {
    return Visibility(
      visible: !_viewmodel.state.isSearching && _viewmodel.state.error == null && !_viewmodel.state.isLoading,
      maintainState: true,
      child: ScrollableMonthChips(
        selectedMonth: _viewmodel.state.selectedMonth,
        onMonthChanged: (selectedMonth) {
          _viewmodel.filterByMonth(selectedMonth);
        },
      ),
    );
  }

  Toolbar _harvestToolbar() {
    final l10n = AppLocalizations.of(context)!;
    return Toolbar(
      title: l10n.appTitle,
      showSearch: _viewmodel.state.isSearching,
      searchHintText: l10n.searchHint,
      searchController: _searchController,
      onSearchTextChanged: (text) {
        _viewmodel.filterByText(text, l10n);
      },
      onSearchToggle: (isSearching) {
        if (isSearching){
          _viewmodel.openSearch();
        } else {
          _searchController.clear();
          _viewmodel.closeSearch();
        }
      },
    );
  }
}