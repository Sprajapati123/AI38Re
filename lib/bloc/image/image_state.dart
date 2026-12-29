import 'package:equatable/equatable.dart';

enum ImageStatus { initial, loading, success, failure }

class ImageState extends Equatable {
  final ImageStatus status;
  final String? imageUrl;
  final String? error;

  const ImageState({
    this.status = ImageStatus.initial,
    this.imageUrl,
    this.error,
  });

  bool get loading => status == ImageStatus.loading;

  @override
  List<Object?> get props => [status, imageUrl, error];
}
