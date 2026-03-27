import '../../domain/entities/movie_entity.dart';

class MovieModel extends MovieEntity {
  const MovieModel({
    required super.id,
    required super.title,
    required super.posterUrl,
    required super.backdropUrl,
    required super.rating,
    required super.releaseYear,
    required super.duration,
    required super.description,
    required super.categories,
    required super.screenshots,
    required super.cast,
    required super.likes,
  });

  factory MovieModel.fromJson(Map<String, dynamic> json) {
    String durationStr = '';
    if (json['runtime'] != null) {
      final runtime = int.tryParse(json['runtime'].toString()) ?? 0;
      final hours = runtime ~/ 60;
      final minutes = runtime % 60;
      durationStr = hours > 0 ? '${hours}h ${minutes}m' : '${minutes}m';
    }

    final List<String> screenshots = [];
    if (json['medium_screenshot_image1'] != null) screenshots.add(json['medium_screenshot_image1']);
    if (json['medium_screenshot_image2'] != null) screenshots.add(json['medium_screenshot_image2']);
    if (json['medium_screenshot_image3'] != null) screenshots.add(json['medium_screenshot_image3']);

    final List<CastEntity> castList = (json['cast'] as List?)?.map((c) {
          return CastEntity(
            name: c['name'] ?? '',
            character: c['character_name'] ?? '',
            imageUrl: c['url_small_image'],
          );
        }).toList() ?? [];

    return MovieModel(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? json['title_english'] ?? '',
      posterUrl: json['medium_cover_image'] ?? '',
      backdropUrl: json['background_image_original'] ?? json['background_image'] ?? '',
      rating: (json['rating'] ?? 0.0).toDouble(),
      releaseYear: (json['year'] ?? '').toString(),
      duration: durationStr,
      description: json['description_full'] ?? json['summary'] ?? '',
      categories: (json['genres'] as List?)?.map((g) => g.toString()).toList() ?? [],
      screenshots: screenshots,
      cast: castList,
      likes: json['like_count'] ?? 0,
    );
  }
}
