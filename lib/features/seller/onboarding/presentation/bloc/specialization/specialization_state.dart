import 'package:equatable/equatable.dart';
import 'specialization_event.dart';

abstract class SpecializationState extends Equatable {
  const SpecializationState();
  
  @override
  List<Object> get props => [];
}

class SpecializationInitial extends SpecializationState {}

class SpecializationSelected extends SpecializationState {
  final SpecializationType selectedType;

  const SpecializationSelected(this.selectedType);

  @override
  List<Object> get props => [selectedType];
}








