import 'package:equatable/equatable.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/entities/movie_detail.dart';
import 'package:ditonton/common/state_enum.dart';

class MovieDetailState extends Equatable {
  final MovieDetail? movie;
  final List<Movie> recommendations;
  final RequestState movieState;
  final RequestState recommendationState;
  final bool isAddedToWatchlist;
  final String message;
  final String watchlistMessage;

  const MovieDetailState({
    this.movie,
    this.recommendations = const [],
    this.movieState = RequestState.Empty,
    this.recommendationState = RequestState.Empty,
    this.isAddedToWatchlist = false,
    this.message = '',
    this.watchlistMessage = '',
  });

  MovieDetailState copyWith({
    MovieDetail? movie,
    List<Movie>? recommendations,
    RequestState? movieState,
    RequestState? recommendationState,
    bool? isAddedToWatchlist,
    String? message,
    String? watchlistMessage,
  }) {
    return MovieDetailState(
      movie: movie ?? this.movie,
      recommendations: recommendations ?? this.recommendations,
      movieState: movieState ?? this.movieState,
      recommendationState: recommendationState ?? this.recommendationState,
      isAddedToWatchlist: isAddedToWatchlist ?? this.isAddedToWatchlist,
      message: message ?? this.message,
      watchlistMessage: watchlistMessage ?? this.watchlistMessage,
    );
  }

  @override
  List<Object?> get props => [
    movie,
    recommendations,
    movieState,
    recommendationState,
    isAddedToWatchlist,
    message,
    watchlistMessage,
  ];
}
