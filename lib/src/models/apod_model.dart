class Apod {
  final String title;
  final String url;
  final String explanation;
  final String mediaType;

  Apod({
    required this.title,
    required this.url,
    required this.explanation,
    required this.mediaType,
  });

  factory Apod.fromJson(Map<String, dynamic> json) {
    return Apod(
      title: json['title'] ?? '',
      url: json['url'] ?? '',
      explanation: json['explanation'] ?? '',
      mediaType: json['media_type'] ?? 'image',
    );
  }
}
