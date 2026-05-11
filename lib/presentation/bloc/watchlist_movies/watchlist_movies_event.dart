import 'package:equatable/equatable.dart';

abstract class WatchlistMoviesEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class FetchWatchlistMovies extends WatchlistMoviesEvent {}
