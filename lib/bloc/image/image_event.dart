import 'package:equatable/equatable.dart';

abstract class ImageEvent extends Equatable {
  const ImageEvent();

  @override
  List<Object?> get props => [];
}

class UploadImage extends ImageEvent {
  final String filePath;

  const UploadImage(this.filePath);

  @override
  List<Object?> get props => [filePath];
}

class SetImageUrl extends ImageEvent {
  final String? url;

  const SetImageUrl(this.url);

  @override
  List<Object?> get props => [url];
}
