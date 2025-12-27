import 'package:equatable/equatable.dart';

abstract class AddRealEstateState extends Equatable {
  const AddRealEstateState();

  @override
  List<Object?> get props => [];
}

class AddRealEstateInitial extends AddRealEstateState {}

class AddRealEstateLoading extends AddRealEstateState {}

class AddRealEstateSuccess extends AddRealEstateState {}

class AddRealEstateError extends AddRealEstateState {
  final String message;

  const AddRealEstateError({required this.message});

  @override
  List<Object?> get props => [message];
}

