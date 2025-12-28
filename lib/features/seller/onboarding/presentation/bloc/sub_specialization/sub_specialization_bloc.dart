import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/sub_category_model.dart';
import 'sub_specialization_event.dart';
import 'sub_specialization_state.dart';

class SubSpecializationBloc
    extends Bloc<SubSpecializationEvent, SubSpecializationState> {
  SubSpecializationBloc() : super(SubSpecializationLoading()) {
    on<LoadSubCategories>(_onLoadSubCategories);
    on<SelectSubCategory>(_onSelectSubCategory);
    on<FinishSelection>(_onFinishSelection);
  }

  void _onLoadSubCategories(
      LoadSubCategories event, Emitter<SubSpecializationState> emit) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));

    // Mock data based on the community categories
    // TODO: Replace with actual API call to /api/categories
    final List<SubCategoryModel> mockData = [
      const SubCategoryModel(
          id: '1',
          title: 'عقارات للايجار',
          icon: Icons.home_work_outlined),
      const SubCategoryModel(
          id: '2', title: 'عقارات للبيع', icon: Icons.sell_outlined),
      const SubCategoryModel(
          id: '3', title: 'غرف للايجار', icon: Icons.bed_outlined),
      const SubCategoryModel(
          id: '4', title: 'الخدمات', icon: Icons.build_outlined),
      const SubCategoryModel(
          id: '5', title: 'مناقصات', icon: Icons.gavel),
      const SubCategoryModel(
          id: '6', title: 'مركبات', icon: Icons.directions_car_outlined),
      const SubCategoryModel(
          id: '7', title: 'فرص العمل', icon: Icons.work_outline),
    ];

    emit(SubSpecializationLoaded(
      subCategories: mockData,
      parentCategoryName: 'قسم المجتمع', // This would be dynamic in real app
    ));
  }

  void _onSelectSubCategory(
      SelectSubCategory event, Emitter<SubSpecializationState> emit) {
    if (state is SubSpecializationLoaded) {
      emit((state as SubSpecializationLoaded)
          .copyWith(selectedSubCategoryId: event.subCategoryId));
    }
  }

  void _onFinishSelection(
      FinishSelection event, Emitter<SubSpecializationState> emit) {
    if (state is SubSpecializationLoaded &&
        (state as SubSpecializationLoaded).selectedSubCategoryId != null) {
      // Perform final action, then emit finished state
      emit(SubSpecializationFinished());
    }
  }
}








