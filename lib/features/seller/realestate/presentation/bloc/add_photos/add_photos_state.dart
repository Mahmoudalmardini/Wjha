import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';

class AddPhotosState extends Equatable {
  final List<XFile> selectedPhotos;
  final bool isPicking;

  const AddPhotosState({
    this.selectedPhotos = const [],
    this.isPicking = false,
  });

  bool get isReadyToProceed => selectedPhotos.length >= 3 && selectedPhotos.length <= 10;
  
  bool get isFull => selectedPhotos.length >= 10;

  AddPhotosState copyWith({
    List<XFile>? selectedPhotos,
    bool? isPicking,
  }) {
    return AddPhotosState(
      selectedPhotos: selectedPhotos ?? this.selectedPhotos,
      isPicking: isPicking ?? this.isPicking,
    );
  }

  @override
  List<Object> get props => [selectedPhotos, isPicking];
}

