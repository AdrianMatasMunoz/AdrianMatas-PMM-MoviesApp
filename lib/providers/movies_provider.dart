import 'package:flutter/material.dart';

import 'package:http/http.dart' as http;
import 'package:movies_app/models/models.dart';

class MoviesProvider extends ChangeNotifier {
  final String _baseUrl = "api.themoviedb.org";
  final String _apiKey = "eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiIyNThiZWZkZWM5YTIxMDAwN2ExNTQ5NzNhMzUyNTc0OSIsIm5iZiI6MTc5MzcwNjI0OS45NDksInN1YiI6IjZhZTljOTA5ZWVhNmYwODc5ZGMzNDFhMyIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.CGVCQWiE6BbAs7v40HM_XuS2xpR0iHoHgEhXtxsnTcA";
  final String _lang = "es-ES";
  final int _page = 1;

  List<Movie> onDisplayMovies = [];
  List<Movie> popularMovies = [];

  Map<int, List<Cast>> casting = {};

  MoviesProvider() {
    print("Movies Provider inicialitzat!");
    getOnDisplayMovies();
    getPopularMovies();
  }

  Future<void> getOnDisplayMovies() async{
    var url = Uri.https(_baseUrl, "3/movie/now_playing", {
      "language": _lang,
      "page": _page.toString()
    });

    // TheMoviesDB s'ha actualitzat, i ara no empra
    // els parametres de l'URL per la clau de l'API
    // ara empra headers, per això l'API key és aquí.
    final response = await http.get(url, headers: {
      "accept": "application/json",
      "Authorization": "Bearer $_apiKey"
    });
    
    final MoviesResponse nowPlayingResponse = MoviesResponse.fromJson(response.body);
    onDisplayMovies = nowPlayingResponse.results;
    notifyListeners();
  }

  Future<void> getPopularMovies() async{
    var url = Uri.https(_baseUrl, "3/movie/popular", {
      "language": _lang,
      "page": _page.toString()
    });

    final response = await http.get(url, headers: {
      "accept": "application/json",
      "Authorization": "Bearer $_apiKey"
    });
    
    final MoviesResponse popularResponse = MoviesResponse.fromJson(response.body);
    popularMovies = popularResponse.results;
    notifyListeners();
  }

  Future<List<Cast>> getMovieCast(int idMovie) async{
    var url = Uri.https(_baseUrl, "3/movie/$idMovie/credits", {
      "language": _lang,
    });

    final response = await http.get(url, headers: {
      "accept": "application/json",
      "Authorization": "Bearer $_apiKey"
    });

    final CreditsResponse creditsResponse = CreditsResponse.fromJson(response.body);

    casting[idMovie] = creditsResponse.cast;
    return creditsResponse.cast;
  }
}