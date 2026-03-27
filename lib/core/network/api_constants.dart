class ApiConstants {
  static const String baseUrl = 'https://movies-api.accel.li/api/v2/';
  static const String apiKey = '';
  
  // Route API for Favorites (Keep as it is since it's a different service)
  static const String routeBaseUrl = 'https://route-movie-apis.vercel.app/';
  static const String routeAuthToken = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjY3NDFkMGFkODZlM2ZmZmIwM2IzOGEwOCIsImVtYWlsIjoiYW1yMjRAZ21haWwuY29tIiwiaWF0IjoxNzMyMzY4MDQ1fQ.vhf0NBQzj8EE9AinCX3ezu4yz1R8CNpt8xBawnTyMhw';
  
  // Endpoints
  static const String listMovies = 'list_movies.json';
  static const String movieDetails = 'movie_details.json';
  static const String movieSuggestions = 'movie_suggestions.json';
  static const String movieParentalGuides = 'movie_parental_guides.json';
  
  static const String addFavorite = 'favorites/add';
  static const String isFavorite = 'favorites/is-favorite'; // /:movieId
}

