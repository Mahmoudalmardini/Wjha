import 'package:equatable/equatable.dart';

abstract class SubSpecializationEvent extends Equatable {
  const SubSpecializationEvent();
  @override
  List<Object> get props => [];
}

class LoadSubCategories extends SubSpecializationEvent {
  // In a real app, you might pass the parent category ID here
  const LoadSubCategories();
}

class SelectSubCategory extends SubSpecializationEvent {
  final String subCategoryId;
  const SelectSubCategory(this.subCategoryId);
  @override
  List<Object> get props => [subCategoryId];
}

class FinishSelection extends SubSpecializationEvent {
  const FinishSelection();
}








