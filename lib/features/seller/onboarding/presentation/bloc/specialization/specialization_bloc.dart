import 'package:flutter_bloc/flutter_bloc.dart';
import 'specialization_event.dart';
import 'specialization_state.dart';

class SpecializationBloc extends Bloc<SpecializationEvent, SpecializationState> {
  SpecializationBloc() : super(SpecializationInitial()) {
    on<SelectSpecialization>(_onSelectSpecialization);
  }

  void _onSelectSpecialization(
    SelectSpecialization event,
    Emitter<SpecializationState> emit,
  ) {
    // In a real app, you might save this selection to a repository here.
    emit(SpecializationSelected(event.type));
  }
}








