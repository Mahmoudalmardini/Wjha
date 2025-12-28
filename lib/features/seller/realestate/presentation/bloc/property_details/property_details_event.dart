import 'package:equatable/equatable.dart';

// --- Dropdown Option Model ---
class DropdownOption extends Equatable {
  final String id;
  final String name;
  
  const DropdownOption(this.id, this.name);
  
  @override
  List<Object?> get props => [id, name];
}

// --- Events ---
abstract class PropertyDetailsEvent extends Equatable {
  const PropertyDetailsEvent();
  
  @override
  List<Object?> get props => [];
}

class UpdateCity extends PropertyDetailsEvent {
  final DropdownOption city;
  const UpdateCity(this.city);
  
  @override
  List<Object?> get props => [city];
}

class UpdateArea extends PropertyDetailsEvent {
  final String area;
  const UpdateArea(this.area);
  
  @override
  List<Object?> get props => [area];
}

class UpdateFurnishing extends PropertyDetailsEvent {
  final DropdownOption furnishing;
  const UpdateFurnishing(this.furnishing);
  
  @override
  List<Object?> get props => [furnishing];
}

class UpdateFacade extends PropertyDetailsEvent {
  final DropdownOption facade;
  const UpdateFacade(this.facade);
  
  @override
  List<Object?> get props => [facade];
}

class UpdatePropertyType extends PropertyDetailsEvent {
  final DropdownOption propertyType;
  const UpdatePropertyType(this.propertyType);
  
  @override
  List<Object?> get props => [propertyType];
}

class UpdateRoomCount extends PropertyDetailsEvent {
  final int count;
  const UpdateRoomCount(this.count);
  
  @override
  List<Object?> get props => [count];
}

class UpdateBathroomCount extends PropertyDetailsEvent {
  final int count;
  const UpdateBathroomCount(this.count);
  
  @override
  List<Object?> get props => [count];
}

class UpdateFloor extends PropertyDetailsEvent {
  final int floor;
  const UpdateFloor(this.floor);
  
  @override
  List<Object?> get props => [floor];
}

class ToggleMainFeature extends PropertyDetailsEvent {
  final String feature;
  const ToggleMainFeature(this.feature);
  
  @override
  List<Object?> get props => [feature];
}

class ToggleOtherFeature extends PropertyDetailsEvent {
  final String feature;
  const ToggleOtherFeature(this.feature);
  
  @override
  List<Object?> get props => [feature];
}

class UpdateDescription extends PropertyDetailsEvent {
  final String description;
  const UpdateDescription(this.description);
  
  @override
  List<Object?> get props => [description];
}

class UpdatePaymentType extends PropertyDetailsEvent {
  final String paymentType;
  const UpdatePaymentType(this.paymentType);
  
  @override
  List<Object?> get props => [paymentType];
}

class SubmitPropertyDetails extends PropertyDetailsEvent {
  const SubmitPropertyDetails();
}

