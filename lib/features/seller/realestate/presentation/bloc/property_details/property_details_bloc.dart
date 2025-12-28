import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/foundation.dart';
import 'property_details_event.dart';
import 'property_details_state.dart';

// --- BLoC ---
class PropertyDetailsBloc extends Bloc<PropertyDetailsEvent, PropertyDetailsState> {
  PropertyDetailsBloc() : super(const PropertyDetailsState()) {
    on<UpdateCity>(_onUpdateCity);
    on<UpdateArea>(_onUpdateArea);
    on<UpdateFurnishing>(_onUpdateFurnishing);
    on<UpdateFacade>(_onUpdateFacade);
    on<UpdatePropertyType>(_onUpdatePropertyType);
    on<UpdateRoomCount>(_onUpdateRoomCount);
    on<UpdateBathroomCount>(_onUpdateBathroomCount);
    on<UpdateFloor>(_onUpdateFloor);
    on<ToggleMainFeature>(_onToggleMainFeature);
    on<ToggleOtherFeature>(_onToggleOtherFeature);
    on<UpdateDescription>(_onUpdateDescription);
    on<UpdatePaymentType>(_onUpdatePaymentType);
    on<SubmitPropertyDetails>(_onSubmitPropertyDetails);
  }

  void _onUpdateCity(
    UpdateCity event,
    Emitter<PropertyDetailsState> emit,
  ) {
    emit(state.copyWith(selectedCity: event.city));
  }

  void _onUpdateArea(
    UpdateArea event,
    Emitter<PropertyDetailsState> emit,
  ) {
    emit(state.copyWith(area: event.area));
  }

  void _onUpdateFurnishing(
    UpdateFurnishing event,
    Emitter<PropertyDetailsState> emit,
  ) {
    emit(state.copyWith(selectedFurnishing: event.furnishing));
  }

  void _onUpdateFacade(
    UpdateFacade event,
    Emitter<PropertyDetailsState> emit,
  ) {
    emit(state.copyWith(selectedFacade: event.facade));
  }

  void _onUpdatePropertyType(
    UpdatePropertyType event,
    Emitter<PropertyDetailsState> emit,
  ) {
    emit(state.copyWith(selectedPropertyType: event.propertyType));
  }

  void _onUpdateRoomCount(
    UpdateRoomCount event,
    Emitter<PropertyDetailsState> emit,
  ) {
    emit(state.copyWith(roomCount: event.count));
  }

  void _onUpdateBathroomCount(
    UpdateBathroomCount event,
    Emitter<PropertyDetailsState> emit,
  ) {
    emit(state.copyWith(bathroomCount: event.count));
  }

  void _onUpdateFloor(
    UpdateFloor event,
    Emitter<PropertyDetailsState> emit,
  ) {
    emit(state.copyWith(floor: event.floor));
  }

  void _onToggleMainFeature(
    ToggleMainFeature event,
    Emitter<PropertyDetailsState> emit,
  ) {
    final updatedFeatures = List<String>.from(state.selectedMainFeatures);
    if (updatedFeatures.contains(event.feature)) {
      updatedFeatures.remove(event.feature);
    } else {
      updatedFeatures.add(event.feature);
    }
    emit(state.copyWith(selectedMainFeatures: updatedFeatures));
  }

  void _onToggleOtherFeature(
    ToggleOtherFeature event,
    Emitter<PropertyDetailsState> emit,
  ) {
    final updatedFeatures = List<String>.from(state.selectedOtherFeatures);
    if (updatedFeatures.contains(event.feature)) {
      updatedFeatures.remove(event.feature);
    } else {
      updatedFeatures.add(event.feature);
    }
    emit(state.copyWith(selectedOtherFeatures: updatedFeatures));
  }

  void _onUpdateDescription(
    UpdateDescription event,
    Emitter<PropertyDetailsState> emit,
  ) {
    emit(state.copyWith(description: event.description));
  }

  void _onUpdatePaymentType(
    UpdatePaymentType event,
    Emitter<PropertyDetailsState> emit,
  ) {
    emit(state.copyWith(paymentType: event.paymentType));
  }

  Future<void> _onSubmitPropertyDetails(
    SubmitPropertyDetails event,
    Emitter<PropertyDetailsState> emit,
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

