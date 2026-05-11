import 'package:flutter_bloc/flutter_bloc.dart';

import 'tv_list_event.dart';
import 'tv_list_state.dart';

import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/usecases/get_on_air_tv.dart';
import 'package:ditonton/domain/usecases/get_popular_tv.dart';
import 'package:ditonton/domain/usecases/get_top_rated_tv.dart';

class TvListBloc extends Bloc<TvListEvent, TvListState> {
  final GetOnAirTv getOnAirTv;
  final GetPopularTv getPopularTv;
  final GetTopRatedTv getTopRatedTv;

  TvListBloc({
    required this.getOnAirTv,
    required this.getPopularTv,
    required this.getTopRatedTv,
  }) : super(const TvListState()) {
    on<FetchOnAirTv>((event, emit) async {
      emit(state.copyWith(onAirState: RequestState.Loading));

      final result = await getOnAirTv.execute();

      result.fold(
        (failure) {
          emit(
            state.copyWith(
              onAirState: RequestState.Error,
              message: failure.message,
            ),
          );
        },
        (data) {
          emit(state.copyWith(onAirState: RequestState.Loaded, onAirTv: data));
        },
      );
    });

    on<FetchPopularTv>((event, emit) async {
      emit(state.copyWith(popularState: RequestState.Loading));

      final result = await getPopularTv.execute();

      result.fold(
        (failure) {
          emit(
            state.copyWith(
              popularState: RequestState.Error,
              message: failure.message,
            ),
          );
        },
        (data) {
          emit(
            state.copyWith(popularState: RequestState.Loaded, popularTv: data),
          );
        },
      );
    });

    on<FetchTopRatedTv>((event, emit) async {
      emit(state.copyWith(topRatedState: RequestState.Loading));

      final result = await getTopRatedTv.execute();

      result.fold(
        (failure) {
          emit(
            state.copyWith(
              topRatedState: RequestState.Error,
              message: failure.message,
            ),
          );
        },
        (data) {
          emit(
            state.copyWith(
              topRatedState: RequestState.Loaded,
              topRatedTv: data,
            ),
          );
        },
      );
    });
  }
}
