import 'package:equatable/equatable.dart';

abstract class AddPhotosEvent extends Equatable {
  const AddPhotosEvent();
  
  @override
  List<Object> get props => [];
}

class PickPhotoEvent extends AddPhotosEvent {
  const PickPhotoEvent();
}

class RemovePhotoEvent extends AddPhotosEvent {
  final int index;
  const RemovePhotoEvent(this.index);
  
  @override
  List<Object> get props => [index];
}

