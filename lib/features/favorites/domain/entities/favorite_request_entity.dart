class FavoriteRequestEntity {
  final String movieId;
  final String name;
  final double rating;
  final String imageURL;
  final String year;

  const FavoriteRequestEntity({
    required this.movieId,
    required this.name,
    required this.rating,
    required this.imageURL,
    required this.year,
  });
}
