import 'package:flutter/material.dart';
import 'package:harvest/domain/models/app_error.dart';
import 'package:harvest/ui/home/vo/produce_vo.dart';

@immutable
class HomeState {
  final bool isLoading;
  final bool isSearching;
  final String searchText;
  final int selectedMonth;
  final List<ProduceVO> produces;
  final AppError? error;

  const HomeState({
    required this.isLoading,
    required this.isSearching,
    required this.searchText,
    required this.selectedMonth,
    required this.produces,
    required this.error
  });

  factory HomeState.initial() {
    return HomeState(
      isLoading: true,
      isSearching: false,
      searchText: '',
      selectedMonth: DateTime.now().month,
      produces: [],
      error: null
    );
  }

  HomeState copyWith({
    bool? isLoading,
    bool? isSearching,
    String? searchText,
    int? selectedMonth,
    List<ProduceVO>? produces,
    AppError? error
  }) {
    return HomeState(
      isLoading: isLoading ?? this.isLoading,
      isSearching: isSearching ?? this.isSearching,
      searchText: searchText ?? this.searchText,
      selectedMonth: selectedMonth ?? this.selectedMonth,
      produces: produces ?? this.produces,
      error: error
    );
  }

}
