import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/usecases/get_tv_detail.dart';
import 'package:ditonton/domain/usecases/get_tv_recommendations.dart';
import 'package:ditonton/domain/usecases/get_watchlist_status_tv.dart';
import 'package:ditonton/domain/usecases/remove_watchlist_tv.dart';
import 'package:ditonton/domain/usecases/save_watchlist_tv.dart';

import 'tv_detail_event.dart';
import 'tv_detail_state.dart';

class TvDetailBloc extends Bloc<TvDetailEvent, TvDetailState> {
  final GetTvDetail getTvDetail;
  final GetTvRecommendations getTvRecommendations;
  final GetWatchListStatusTv getWatchlistStatusTv;
  final SaveWatchlistTv saveWatchlistTv;
  final RemoveWatchlistTv removeWatchlistTv;

  TvDetailBloc({
    required this.getTvDetail,
    required this.getTvRecommendations,
    required this.getWatchlistStatusTv,
    required this.saveWatchlistTv,
    required this.removeWatchlistTv,
  }) : super(const TvDetailState()) {
    on<FetchTvDetail>(_onFetchTvDetail);
    on<AddTvWatchlist>(_onAddWatchlist);
    on<RemoveTvWatchlist>(_onRemoveWatchlist);
    on<LoadTvWatchlistStatus>(_onLoadWatchlistStatus);
  }

  Future<void> _onFetchTvDetail(
    FetchTvDetail event,
    Emitter<TvDetailState> emit,
  ) async {
    emit(state.copyWith(tvState: RequestState.Loading));

    final detailResult = await getTvDetail.execute(event.id);
    final recommendationResult = await getTvRecommendations.execute(event.id);

    detailResult.fold(
      (failure) {
        emit(
          state.copyWith(tvState: RequestState.Error, message: failure.message),
        );
      },
      (tv) async {
        recommendationResult.fold(
          (failure) {
            emit(
              state.copyWith(
                recommendationState: RequestState.Error,
                message: failure.message,
              ),
            );
          },
          (recommendations) {
            emit(
              state.copyWith(
                tv: tv,
                tvState: RequestState.Loaded,
                recommendations: recommendations,
                recommendationState: RequestState.Loaded,
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _onAddWatchlist(
    AddTvWatchlist event,
    Emitter<TvDetailState> emit,
  ) async {
    final result = await saveWatchlistTv.execute(event.tv);

    result.fold(
      (failure) {
        emit(state.copyWith(watchlistMessage: failure.message));
      },
      (successMessage) {
        emit(state.copyWith(watchlistMessage: successMessage));
      },
    );

    add(LoadTvWatchlistStatus(event.tv.id));
  }

  Future<void> _onRemoveWatchlist(
    RemoveTvWatchlist event,
    Emitter<TvDetailState> emit,
  ) async {
    final result = await removeWatchlistTv.execute(event.tv);

    result.fold(
      (failure) {
        emit(state.copyWith(watchlistMessage: failure.message));
      },
      (successMessage) {
        emit(state.copyWith(watchlistMessage: successMessage));
      },
    );

    add(LoadTvWatchlistStatus(event.tv.id));
  }

  Future<void> _onLoadWatchlistStatus(
    LoadTvWatchlistStatus event,
    Emitter<TvDetailState> emit,
  ) async {
    final result = await getWatchlistStatusTv.execute(event.id);

    emit(state.copyWith(isAddedToWatchlist: result));
  }
}
