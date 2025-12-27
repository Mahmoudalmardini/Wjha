import 'package:equatable/equatable.dart';

// --- Events ---
abstract class GeneralDetailsEvent extends Equatable {
  const GeneralDetailsEvent();
  
  @override
  List<Object?> get props => [];
}

class UpdateMainAddress extends GeneralDetailsEvent {
  final String address;
  const UpdateMainAddress(this.address);
  
  @override
  List<Object?> get props => [address];
}

class UpdateLocation extends GeneralDetailsEvent {
  final String location;
  const UpdateLocation(this.location);
  
  @override
  List<Object?> get props => [location];
}

class UpdatePrice extends GeneralDetailsEvent {
  final String price;
  const UpdatePrice(this.price);
  
  @override
  List<Object?> get props => [price];
}

class UpdateCurrency extends GeneralDetailsEvent {
  final String currency;
  const UpdateCurrency(this.currency);
  
  @override
  List<Object?> get props => [currency];
}

class UpdatePaymentType extends GeneralDetailsEvent {
  final String paymentType; // 'cash' or 'installments'
  const UpdatePaymentType(this.paymentType);
  
  @override
  List<Object?> get props => [paymentType];
}

class SubmitGeneralDetails extends GeneralDetailsEvent {
  const SubmitGeneralDetails();
}

