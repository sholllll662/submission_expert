import 'package:flutter_bloc/flutter_bloc.dart';

import 'watchlist_movies_event.dart';
import 'watchlist_movies_state.dart';

import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/usecases/get_watchlist_movies.dart';

class WatchlistMoviesBloc
    extends Bloc<WatchlistMoviesEvent, WatchlistMoviesState> {
  final GetWatchlistMovies getWatchlistMovies;

  WatchlistMoviesBloc(this.getWatchlistMovies)
    : super(const WatchlistMoviesState()) {
    on<FetchWatchlistMovies>((event, emit) async {
      emit(state.copyWith(state: RequestState.Loading));

      final result = await getWatchlistMovies.execute();

      result.fold(
        (failure) {
          emit(
            state.copyWith(state: RequestState.Error, message: failure.message),
          );
        },
        (moviesData) {
          emit(state.copyWith(state: RequestState.Loaded, movies: moviesData));
        },
      );
    });
  }
}
