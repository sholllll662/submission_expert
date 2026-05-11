import 'package:equatable/equatable.dart';

abstract class MovieSearchEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class OnMovieQueryChanged extends MovieSearchEvent {
  final String query;

  OnMovieQueryChanged(this.query);

  @override
  List<Object> get props => [query];
}
