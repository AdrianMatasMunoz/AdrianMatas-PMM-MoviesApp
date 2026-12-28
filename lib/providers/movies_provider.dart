import 'package:flutter/material.dart';

import 'dart:convert' as convert;
import 'package:http/http.dart' as http;
import 'package:movies_app/models/models.dart';

class MoviesProvider extends ChangeNotifier {
  final String _baseUrl = "api.themoviedb.org";
  final String _apiKey = "eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiIyNThiZWZkZWM5YTIxMDAwN2ExNTQ5NzNhMzUyNTc0OSIsIm5iZiI6MTc5MzcwNjI0OS45NDksInN1YiI6IjZhZTljOTA5ZWVhNmYwODc5ZGMzNDFhMyIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.CGVCQWiE6BbAs7v40HM_XuS2xpR0iHoHgEhXtxsnTcA";
  final String _lang = "es-ES";
  final int _page = 1;

  List<Movie> onDisplayMovies = [];

  MoviesProvider() {
    print("Movies Provider inicialitzat!");
    getOnDisplayMovies();
  }

  Future<void> getOnDisplayMovies() async{
    print("getOnDisplayMovies");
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
    
    final NowPlayingResponse nowPlayingResponse = NowPlayingResponse.fromJson(response.body);
    onDisplayMovies = nowPlayingResponse.results;
  }
}