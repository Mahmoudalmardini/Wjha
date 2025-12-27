import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/foundation.dart';
import 'general_details_event.dart';
import 'general_details_state.dart';

// --- BLoC ---
class GeneralDetailsBloc extends Bloc<GeneralDetailsEvent, GeneralDetailsState> {
  GeneralDetailsBloc() : super(const GeneralDetailsState()) {
    on<UpdateMainAddress>(_onUpdateMainAddress);
    on<UpdateLocation>(_onUpdateLocation);
    on<UpdatePrice>(_onUpdatePrice);
    on<UpdateCurrency>(_onUpdateCurrency);
    on<UpdatePaymentType>(_onUpdatePaymentType);
    on<SubmitGeneralDetails>(_onSubmitGeneralDetails);
  }

  void _onUpdateMainAddress(
    UpdateMainAddress event,
    Emitter<GeneralDetailsState> emit,
  ) {
    emit(state.copyWith(mainAddress: event.address));
  }

  void _onUpdateLocation(
    UpdateLocation event,
    Emitter<GeneralDetailsState> emit,
  ) {
    emit(state.copyWith(location: event.location));
  }

  void _onUpdatePrice(
    UpdatePrice event,
    Emitter<GeneralDetailsState> emit,
  ) {
    emit(state.copyWith(price: event.price));
  }

  void _onUpdateCurrency(
    UpdateCurrency event,
    Emitter<GeneralDetailsState> emit,
  ) {
    emit(state.copyWith(selectedCurrency: event.currency));
  }

  void _onUpdatePaymentType(
    UpdatePaymentType event,
    Emitter<GeneralDetailsState> emit,
  ) {
    emit(state.copyWith(paymentType: event.paymentType));
  }

  Future<void> _onSubmitGeneralDetails(
    SubmitGeneralDetails event,
    Emitter<GeneralDetailsState> emit,
  ) async {
    if (!state.isValid) {
      debugPrint('Form is not valid');
      return;
    }

    emit(state.copyWith(isSubmitting: true));
    
    // Simulate network request
    await Future.delayed(const Duration(seconds: 1));
    
    emit(state.copyWith(
      isSubmitting: false,
      isSuccess: true,
    ));
  }
}

