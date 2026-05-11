import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ditonton/domain/usecases/search_tv.dart';

import 'tv_search_event.dart';
import 'tv_search_state.dart';

class TvSearchBloc extends Bloc<TvSearchEvent, TvSearchState> {
  final SearchTv searchTv;

  TvSearchBloc(this.searchTv) : super(TvSearchEmpty()) {
    on<FetchTvSearch>((event, emit) async {
      emit(TvSearchLoading());

      final result = await searchTv.execute(event.query);

      result.fold(
        (failure) {
          emit(TvSearchError(failure.message));
        },
        (data) {
          emit(TvSearchLoaded(data));
        },
      );
    });
  }
}
