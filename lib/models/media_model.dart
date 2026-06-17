class MediaModel {
  final String flag;
  final String emblem;
  final String orthographic;

  MediaModel({
    required this.flag,
    required this.emblem,
    required this.orthographic,
  });

  factory MediaModel.fromJson(Map<String, dynamic> json) {
    return MediaModel(
      flag: (json['flag'] ?? '').toString(),
      emblem: (json['emblem'] ?? '').toString(),
      orthographic: (json['orthographic'] ?? '').toString(),
    );
  }
} 