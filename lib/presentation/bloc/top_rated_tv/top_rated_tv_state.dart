import 'package:equatable/equatable.dart';
import 'package:ditonton/domain/entities/tv.dart';

abstract class TopRatedTvState extends Equatable {
  @override
  List<Object> get props => [];
}

class TopRatedTvEmpty extends TopRatedTvState {}

class TopRatedTvLoading extends TopRatedTvState {}

class TopRatedTvLoaded extends TopRatedTvState {
  final List<Tv> tvList;

  TopRatedTvLoaded(this.tvList);

  @override
  List<Object> get props => [tvList];
}

class TopRatedTvError extends TopRatedTvState {
  final String message;

  TopRatedTvError(this.message);

  @override
  List<Object> get props => [message];
}
