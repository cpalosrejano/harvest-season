
import 'package:flutter/cupertino.dart';
import 'package:harvest/data/repositories/produce_repository.dart';
import 'package:harvest/domain/models/app_error.dart';
import 'package:harvest/domain/models/produce.dart';
import 'package:harvest/domain/models/produce_type.dart';
import 'package:harvest/l10n/app_localizations.dart';
import 'package:harvest/ui/home/home_state.dart';
import 'package:harvest/ui/home/vo/produce_vo.dart';
import 'package:harvest/domain/models/result.dart';
import 'package:harvest/utils/string_utils.dart';

class HomeViewmodel extends ChangeNotifier {
  final ProduceRepository _repository;

  late HomeState _state;
  HomeState get state => _state;

  HomeViewmodel(this._repository) {
    _init();
  }

  Future<void> _init() async {
    _state = HomeState.initial();
    notifyListeners();

    // 1. sync data (remote -> local -> memory)
    Result<void> response = await _repository.syncData();

    switch (response) {
      case Failure(:AppError error):
        _onFailure(error);
      case Success():
        _updateProducesList();
    }
  }

  void retrySync() {
    _init();
  }

  void openSearch() {
    _state = _state.copyWith(isSearching: true, searchText: '', error: null);
    _updateProducesList();
  }

  void filterByText(String text, AppLocalizations l10n) {
    _state = _state.copyWith(searchText: text, error: null);

    final List<ProduceType> categories = [];
    if (normalize(l10n.fruits).contains(normalize(text))) {
      categories.add(ProduceType.fruit);
    }
    if (normalize(l10n.vegetables).contains(normalize(text))) {
      categories.add(ProduceType.vegetable);
    }

    _updateProducesList(categories: categories);
  }

  void closeSearch() {
    _state = _state.copyWith(isSearching: false, searchText: '', error: null);
    _updateProducesList();
  }

  void filterByMonth(int month) {
    _state = _state.copyWith(selectedMonth: month, isSearching: false, searchText: '', error: null);
    _updateProducesList();
  }

  // helper to get produces either by text or by month
  void _updateProducesList({List<ProduceType>? categories}) {
    final response = _state.isSearching
        ? _repository.filterProduceByText(_state.searchText, categories: categories)
        : _repository.filterProduceByMonth(_state.selectedMonth);

    switch (response) {
      case Failure(:AppError error):
        _onFailure(error);
        return;
      case Success(:List<Produce> data):
        _onSuccess(data);
        return;
    }
  }

  void _onSuccess(List<Produce> data) {
    final voLost = data.map((p) => ProduceVO.fromDomain(p)).toList();
    voLost.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

    _state = _state.copyWith(
      isLoading: false,
      produces: voLost,
      error: null,
    );
    notifyListeners();
  }

  void _onFailure(AppError error) {
    _state = _state.copyWith(
      isLoading: false,
      produces: [],
      error: error,
    );
    notifyListeners();
  }

}