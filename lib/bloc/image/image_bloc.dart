import 'package:ai38re/bloc/image/image_event.dart';
import 'package:ai38re/bloc/image/image_state.dart';
import 'package:ai38re/repo/image_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ImageBloc extends Bloc<ImageEvent, ImageState> {
  final ImageRepo _imageRepo;

  ImageBloc({required ImageRepo imageRepo})
      : _imageRepo = imageRepo,
        super(const ImageState()) {
    on<UploadImage>(_onUploadImage);
    on<SetImageUrl>(_onSetImageUrl);
  }

  Future<void> _onUploadImage(
    UploadImage event,
    Emitter<ImageState> emit,
  ) async {
    emit(ImageState(status: ImageStatus.loading, imageUrl: state.imageUrl));
    try {
      final url = await _imageRepo.uploadImage(event.filePath);
      emit(ImageState(status: ImageStatus.success, imageUrl: url));
    } on Exception catch (e) {
      emit(ImageState(
        status: ImageStatus.failure,
        imageUrl: state.imageUrl,
        error: e.toString(),
      ));
    }
  }

  void _onSetImageUrl(SetImageUrl event, Emitter<ImageState> emit) {
    emit(ImageState(status: ImageStatus.success, imageUrl: event.url));
  }
}
