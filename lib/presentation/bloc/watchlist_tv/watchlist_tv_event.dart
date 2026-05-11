import 'package:equatable/equatable.dart';

abstract class WatchlistTvEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class FetchWatchlistTv extends WatchlistTvEvent {}
