import 'package:equatable/equatable.dart';
import 'package:wejha/features/real_estate/add_real_estate/domain/entities/real_estate_params.dart';

abstract class AddRealEstateEvent extends Equatable {
  const AddRealEstateEvent();

  @override
  List<Object?> get props => [];
}

class SubmitRealEstateEvent extends AddRealEstateEvent {
  final RealEstateParams params;

  const SubmitRealEstateEvent({required this.params});

  @override
  List<Object?> get props => [params];
}

class ResetAddRealEstateEvent extends AddRealEstateEvent {
  const ResetAddRealEstateEvent();
}

