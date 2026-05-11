import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:ditonton/domain/usecases/get_top_rated_tv.dart';

import 'top_rated_tv_event.dart';
import 'top_rated_tv_state.dart';

class TopRatedTvBloc extends Bloc<TopRatedTvEvent, TopRatedTvState> {
  final GetTopRatedTv getTopRatedTv;

  TopRatedTvBloc(this.getTopRatedTv) : super(TopRatedTvEmpty()) {
    on<FetchTopRatedTv>((event, emit) async {
      emit(TopRatedTvLoading());

      final result = await getTopRatedTv.execute();

      result.fold(
        (failure) {
          emit(TopRatedTvError(failure.message));
        },
        (data) {
          emit(TopRatedTvLoaded(data));
        },
      );
    });
  }
}
