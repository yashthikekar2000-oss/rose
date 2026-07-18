import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../compliment_data.dart';

class ComplimentIdeasState extends Equatable {
  final String category;
  final String? selectedLine;

  const ComplimentIdeasState({
    this.category = 'Flirty',
    this.selectedLine,
  });

  List<String> get lines => ComplimentData.linesFor(category);

  ComplimentIdeasState copyWith({
    String? category,
    String? selectedLine,
    bool clearSelection = false,
  }) {
    return ComplimentIdeasState(
      category: category ?? this.category,
      selectedLine: clearSelection ? null : (selectedLine ?? this.selectedLine),
    );
  }

  @override
  List<Object?> get props => [category, selectedLine];
}

class ComplimentIdeasCubit extends Cubit<ComplimentIdeasState> {
  ComplimentIdeasCubit({String initialCategory = 'Flirty'})
      : super(ComplimentIdeasState(category: initialCategory));

  void selectCategory(String category) {
    // Switching category clears the current selection.
    emit(state.copyWith(category: category, clearSelection: true));
  }

  void selectLine(String line) => emit(state.copyWith(selectedLine: line));
}
