import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ditonton/domain/usecases/search_movies.dart';

import 'movie_search_event.dart';
import 'movie_search_state.dart';

class MovieSearchBloc extends Bloc<MovieSearchEvent, MovieSearchState> {
  final SearchMovies searchMovies;

  MovieSearchBloc(this.searchMovies) : super(MovieSearchEmpty()) {
    on<OnMovieQueryChanged>((event, emit) async {
      emit(MovieSearchLoading());

      final result = await searchMovies.execute(event.query);

      result.fold(
        (failure) {
          emit(MovieSearchError(failure.message));
        },
        (data) {
          emit(MovieSearchLoaded(data));
        },
      );
    });
  }
}
