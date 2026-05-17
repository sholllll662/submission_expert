import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/domain/usecases/get_on_air_tv.dart';
import 'package:ditonton/domain/usecases/get_popular_tv.dart';
import 'package:ditonton/domain/usecases/get_top_rated_tv.dart';
import 'package:ditonton/presentation/bloc/tv_list/tv_list_bloc.dart';
import 'package:ditonton/presentation/bloc/tv_list/tv_list_event.dart';
import 'package:ditonton/presentation/bloc/tv_list/tv_list_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../dummy_data/dummy_objects.dart';

class MockGetOnAirTv extends Mock implements GetOnAirTv {}

class MockGetPopularTv extends Mock implements GetPopularTv {}

class MockGetTopRatedTv extends Mock implements GetTopRatedTv {}

void main() {
  late TvListBloc bloc;
  late MockGetOnAirTv mockGetOnAirTv;
  late MockGetPopularTv mockGetPopularTv;
  late MockGetTopRatedTv mockGetTopRatedTv;
  final tvList = <Tv>[tTv];

  setUp(() {
    mockGetOnAirTv = MockGetOnAirTv();
    mockGetPopularTv = MockGetPopularTv();
    mockGetTopRatedTv = MockGetTopRatedTv();
    bloc = TvListBloc(
      getOnAirTv: mockGetOnAirTv,
      getPopularTv: mockGetPopularTv,
      getTopRatedTv: mockGetTopRatedTv,
    );
  });

  blocTest<TvListBloc, TvListState>(
    'emits loading and on air data when fetch on air succeeds',
    build: () {
      when(() => mockGetOnAirTv.execute()).thenAnswer((_) async => Right(tvList));
      return bloc;
    },
    act: (bloc) => bloc.add(FetchOnAirTv()),
    expect: () => [
      const TvListState(onAirState: RequestState.Loading),
      TvListState(onAirState: RequestState.Loaded, onAirTv: tvList),
    ],
  );

  blocTest<TvListBloc, TvListState>(
    'emits loading and popular error when fetch popular fails',
    build: () {
      when(
        () => mockGetPopularTv.execute(),
      ).thenAnswer((_) async => Left(ServerFailure('Failed')));
      return bloc;
    },
    act: (bloc) => bloc.add(FetchPopularTv()),
    expect: () => [
      const TvListState(popularState: RequestState.Loading),
      const TvListState(
        popularState: RequestState.Error,
        message: 'Failed',
      ),
    ],
  );

  blocTest<TvListBloc, TvListState>(
    'emits loading and top rated data when fetch top rated succeeds',
    build: () {
      when(
        () => mockGetTopRatedTv.execute(),
      ).thenAnswer((_) async => Right(tvList));
      return bloc;
    },
    act: (bloc) => bloc.add(FetchTopRatedTv()),
    expect: () => [
      const TvListState(topRatedState: RequestState.Loading),
      TvListState(topRatedState: RequestState.Loaded, topRatedTv: tvList),
    ],
  );
}
