import 'package:flutter/material.dart';

class MoviesProvider extends ChangeNotifier {
  MoviesProvider() {
    print("Movies Provider inicialitzat!");
    getOnDisplayMovies();
  }

  Future<void> getOnDisplayMovies() async{
    print("getOnDisplayMovies");
  }
}