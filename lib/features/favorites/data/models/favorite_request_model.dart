import '../../domain/entities/favorite_request_entity.dart';

class FavoriteRequestModel extends FavoriteRequestEntity {
  const FavoriteRequestModel({
    required super.movieId,
    required super.name,
    required super.rating,
    required super.imageURL,
    required super.year,
  });

  Map<String, dynamic> toJson() {
    return {
      'movieId': movieId,
      'name': name,
      'rating': rating,
      'imageURL': imageURL,
      'year': year,
    };
  }
}
