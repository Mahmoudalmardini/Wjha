import 'package:equatable/equatable.dart';
import '../../../data/models/sub_category_model.dart';

abstract class SubSpecializationState extends Equatable {
  const SubSpecializationState();
  @override
  List<Object?> get props => [];
}

class SubSpecializationLoading extends SubSpecializationState {}

class SubSpecializationLoaded extends SubSpecializationState {
  final List<SubCategoryModel> subCategories;
  final String? selectedSubCategoryId;
  final String parentCategoryName; // e.g., "قسم المجتمع"

  const SubSpecializationLoaded({
    required this.subCategories,
    required this.parentCategoryName,
    this.selectedSubCategoryId,
  });

  SubSpecializationLoaded copyWith({
    List<SubCategoryModel>? subCategories,
    String? selectedSubCategoryId,
    String? parentCategoryName,
  }) {
    return SubSpecializationLoaded(
      subCategories: subCategories ?? this.subCategories,
      selectedSubCategoryId:
          selectedSubCategoryId ?? this.selectedSubCategoryId,
      parentCategoryName: parentCategoryName ?? this.parentCategoryName,
    );
  }

  @override
  List<Object?> get props =>
      [subCategories, selectedSubCategoryId, parentCategoryName];
}

class SubSpecializationFinished extends SubSpecializationState {}








