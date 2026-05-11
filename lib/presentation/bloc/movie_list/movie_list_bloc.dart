import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ditonton/domain/usecases/get_now_playing_movies.dart';
import 'package:ditonton/domain/usecases/get_popular_movies.dart';
import 'package:ditonton/domain/usecases/get_top_rated_movies.dart';

import 'movie_list_event.dart';
import 'movie_list_state.dart';

class MovieListBloc extends Bloc<MovieListEvent, MovieListState> {
  final GetNowPlayingMovies getNowPlayingMovies;
  final GetPopularMovies getPopularMovies;
  final GetTopRatedMovies getTopRatedMovies;

  MovieListBloc({
    required this.getNowPlayingMovies,
    required this.getPopularMovies,
    required this.getTopRatedMovies,
  }) : super(const MovieListState()) {
    on<FetchNowPlayingMovies>((event, emit) async {
      emit(state.copyWith(isLoading: true));

      final result = await getNowPlayingMovies.execute();

      result.fold(
        (failure) {
          emit(state.copyWith(isLoading: false, message: failure.message));
        },
        (data) {
          emit(state.copyWith(isLoading: false, nowPlayingMovies: data));
        },
      );
    });

    on<FetchPopularMovies>((event, emit) async {
      emit(state.copyWith(isLoading: true));

      final result = await getPopularMovies.execute();

      result.fold(
        (failure) {
          emit(state.copyWith(isLoading: false, message: failure.message));
        },
        (data) {
          emit(state.copyWith(isLoading: false, popularMovies: data));
        },
      );
    });

    on<FetchTopRatedMovies>((event, emit) async {
      emit(state.copyWith(isLoading: true));

      final result = await getTopRatedMovies.execute();

      result.fold(
        (failure) {
          emit(state.copyWith(isLoading: false, message: failure.message));
        },
        (data) {
          emit(state.copyWith(isLoading: false, topRatedMovies: data));
        },
      );
    });
  }
}
