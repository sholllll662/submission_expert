import 'package:equatable/equatable.dart';

abstract class TvListEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class FetchOnAirTv extends TvListEvent {}

class FetchPopularTv extends TvListEvent {}

class FetchTopRatedTv extends TvListEvent {}
