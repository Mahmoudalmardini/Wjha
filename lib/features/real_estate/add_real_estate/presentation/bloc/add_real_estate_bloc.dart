import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wejha/features/real_estate/add_real_estate/domain/usecases/add_real_estate_usecase.dart';
import 'package:wejha/features/real_estate/add_real_estate/presentation/bloc/add_real_estate_event.dart';
import 'package:wejha/features/real_estate/add_real_estate/presentation/bloc/add_real_estate_state.dart';

class AddRealEstateBloc extends Bloc<AddRealEstateEvent, AddRealEstateState> {
  final AddRealEstate addRealEstate;

  AddRealEstateBloc({required this.addRealEstate})
      : super(AddRealEstateInitial()) {
    on<SubmitRealEstateEvent>(_onSubmitRealEstate);
    on<ResetAddRealEstateEvent>(_onReset);
  }

  Future<void> _onSubmitRealEstate(
    SubmitRealEstateEvent event,
    Emitter<AddRealEstateState> emit,
  ) async {
    emit(AddRealEstateLoading());

    final result = await addRealEstate(
      AddRealEstateParams(params: event.params),
    );

    result.fold(
      (failure) => emit(AddRealEstateError(message: failure.message)),
      (_) => emit(AddRealEstateSuccess()),
    );
  }

  void _onReset(
    ResetAddRealEstateEvent event,
    Emitter<AddRealEstateState> emit,
  ) {
    emit(AddRealEstateInitial());
  }
}

