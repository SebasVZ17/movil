class Movie {
  String title;
  String genre;
  bool watched;

  Movie({
    required this.title,
    required this.genre,
    required this.watched,

  });

  Future <List<Movie>>fetchMovies()async{
    await Future.delayed(Duration(seconds:2));
    return [
      Movie(title:'El coco',genre: 'Horror',watched: true),
      Movie(title:'Rapido y furioso',genre: 'Accion',watched: true),
      Movie(title:'Duro de matar',genre: 'Comedia',watched: true)
    ];
  }
}
