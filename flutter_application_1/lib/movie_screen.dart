import 'package:flutter/material.dart';
import'movie.dart';

class MovieScreen extends StatefulWidget {
State<MovieScreen> createState()=> _MovieScreenState();
}


class _MovieScreenState extends State<MovieScreen>{
  bool isLoading=false;
  List<Movie> movies=[];
  String errorMesagge='';

  @override
  void initState(){
    super.initState();
    loadMovies();
  }
  Future<void> loadMovies()async{
    setState((){
      isLoading=true;
      errorMesagge='';

    });
    try {
      final data=await fetchMovies();
      setState((){
        movies=data;
        isLoading=false;
      });
    } catch(e){
      setState((){
        errorMesagge='Hay un error al cargar.';
        isLoading=false;
      });
    }
  }

  Future <List<Movie>>fetchMovies()async{
    await Future.delayed(Duration(seconds:2));
    return [
      Movie(title:'El coco',genre: 'Horror',watched: true),
      Movie(title:'Rapido y furioso',genre: 'Accion',watched: true),
      Movie(title:'Duro de matar',genre: 'Comedia',watched: true)
    ];
  }
  @override
  Widget build(BuildContext context){
    return Scaffold(
      
        appBar:AppBar(
          title:Text('Peliculas'),

        ),
        body:_buildBody()
    );
  }
  Widget _buildBody(){
    if(isLoading){
      return Row(children: [
        CircularProgressIndicator(),
        SizedBox(width:16),
        Text('Esta cargando,espere...')
      ]);
    }
    if(errorMesagge.isNotEmpty){
      return Center(child: Text(errorMesagge),);
    }
    if(movies.isEmpty){
      return Center(child: Text('No hay peliculas disponibles'),);
    }
    return ListView.builder(
      itemCount: movies.length,
      itemBuilder: (context,index){
        final movie=movies[index];

        return ListTile(
          leading:Icon(
            movie.watched ? Icons.check_circle : Icons.radio_button_unchecked
          ),
          title:Text(movie.title),
          subtitle: Text(movie.genre),
        );
      },
    );
  }

  }


