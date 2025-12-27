import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'add_photos_event.dart';
import 'add_photos_state.dart';

class AddPhotosBloc extends Bloc<AddPhotosEvent, AddPhotosState> {
  final ImagePicker _picker = ImagePicker();

  AddPhotosBloc() : super(const AddPhotosState()) {
    on<PickPhotoEvent>(_onPickPhoto);
    on<RemovePhotoEvent>(_onRemovePhoto);
  }

  Future<void> _onPickPhoto(
      PickPhotoEvent event, Emitter<AddPhotosState> emit) async {
    if (state.isFull) return;

    emit(state.copyWith(isPicking: true));

    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      
      if (image != null) {
        final updatedList = List<XFile>.from(state.selectedPhotos)..add(image);
        emit(state.copyWith(selectedPhotos: updatedList, isPicking: false));
      } else {
        emit(state.copyWith(isPicking: false));
      }
    } catch (e) {
      debugPrint("Error picking image: $e");
      emit(state.copyWith(isPicking: false));
    }
  }

  void _onRemovePhoto(
      RemovePhotoEvent event, Emitter<AddPhotosState> emit) {
    final updatedList = List<XFile>.from(state.selectedPhotos)..removeAt(event.index);
    emit(state.copyWith(selectedPhotos: updatedList));
  }
}

