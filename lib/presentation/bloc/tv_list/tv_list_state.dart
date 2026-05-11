import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:equatable/equatable.dart';

class TvListState extends Equatable {
  final List<Tv> onAirTv;
  final RequestState onAirState;

  final List<Tv> popularTv;
  final RequestState popularState;

  final List<Tv> topRatedTv;
  final RequestState topRatedState;

  final String message;

  const TvListState({
    this.onAirTv = const [],
    this.onAirState = RequestState.Empty,
    this.popularTv = const [],
    this.popularState = RequestState.Empty,
    this.topRatedTv = const [],
    this.topRatedState = RequestState.Empty,
    this.message = '',
  });

  TvListState copyWith({
    List<Tv>? onAirTv,
    RequestState? onAirState,
    List<Tv>? popularTv,
    RequestState? popularState,
    List<Tv>? topRatedTv,
    RequestState? topRatedState,
    String? message,
  }) {
    return TvListState(
      onAirTv: onAirTv ?? this.onAirTv,
      onAirState: onAirState ?? this.onAirState,
      popularTv: popularTv ?? this.popularTv,
      popularState: popularState ?? this.popularState,
      topRatedTv: topRatedTv ?? this.topRatedTv,
      topRatedState: topRatedState ?? this.topRatedState,
      message: message ?? this.message,
    );
  }

  @override
  List<Object> get props => [
    onAirTv,
    onAirState,
    popularTv,
    popularState,
    topRatedTv,
    topRatedState,
    message,
  ];
}
