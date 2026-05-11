import 'package:ditonton/domain/entities/tv_detail.dart';
import 'package:equatable/equatable.dart';

abstract class TvDetailEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class FetchTvDetail extends TvDetailEvent {
  final int id;

  FetchTvDetail(this.id);

  @override
  List<Object?> get props => [id];
}

class AddTvWatchlist extends TvDetailEvent {
  final TvDetail tv;

  AddTvWatchlist(this.tv);

  @override
  List<Object?> get props => [tv];
}

class RemoveTvWatchlist extends TvDetailEvent {
  final TvDetail tv;

  RemoveTvWatchlist(this.tv);

  @override
  List<Object?> get props => [tv];
}

class LoadTvWatchlistStatus extends TvDetailEvent {
  final int id;

  LoadTvWatchlistStatus(this.id);

  @override
  List<Object?> get props => [id];
}
