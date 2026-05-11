import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:equatable/equatable.dart';

class WatchlistMoviesState extends Equatable {
  final RequestState state;
  final List<Movie> movies;
  final String message;

  const WatchlistMoviesState({
    this.state = RequestState.Empty,
    this.movies = const [],
    this.message = '',
  });

  WatchlistMoviesState copyWith({
    RequestState? state,
    List<Movie>? movies,
    String? message,
  }) {
    return WatchlistMoviesState(
      state: state ?? this.state,
      movies: movies ?? this.movies,
      message: message ?? this.message,
    );
  }

  @override
  List<Object> get props => [state, movies, message];
}
