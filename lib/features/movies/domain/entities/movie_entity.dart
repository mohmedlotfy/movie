class MovieEntity {
  final String id;
  final String title;
  final String posterUrl;
  final String backdropUrl;
  final double rating;
  final String releaseYear;
  final String duration;
  final String description;
  final List<String> categories;
  final List<String> screenshots;
  final List<CastEntity> cast;
  final int likes;

  const MovieEntity({
    required this.id,
    required this.title,
    required this.posterUrl,
    required this.backdropUrl,
    required this.rating,
    required this.releaseYear,
    required this.duration,
    required this.description,
    required this.categories,
    required this.screenshots,
    required this.cast,
    required this.likes,
  });
}

class CastEntity {
  final String name;
  final String character;
  final String? imageUrl;

  const CastEntity({
    required this.name,
    required this.character,
    this.imageUrl,
  });
}

