import 'package:equatable/equatable.dart';

abstract class SpecializationEvent extends Equatable {
  const SpecializationEvent();

  @override
  List<Object> get props => [];
}

enum SpecializationType { community, sales }

class SelectSpecialization extends SpecializationEvent {
  final SpecializationType type;

  const SelectSpecialization(this.type);

  @override
  List<Object> get props => [type];
}








