import 'package:equatable/equatable.dart';

abstract class TvSearchEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class FetchTvSearch extends TvSearchEvent {
  final String query;

  FetchTvSearch(this.query);

  @override
  List<Object> get props => [query];
}
