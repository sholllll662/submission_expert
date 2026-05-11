import 'package:equatable/equatable.dart';
import 'package:ditonton/domain/entities/tv.dart';

abstract class PopularTvState extends Equatable {
  @override
  List<Object> get props => [];
}

class PopularTvEmpty extends PopularTvState {}

class PopularTvLoading extends PopularTvState {}

class PopularTvLoaded extends PopularTvState {
  final List<Tv> tvList;

  PopularTvLoaded(this.tvList);

  @override
  List<Object> get props => [tvList];
}

class PopularTvError extends PopularTvState {
  final String message;

  PopularTvError(this.message);

  @override
  List<Object> get props => [message];
}
