import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/usecases/get_movie_detail.dart';
import 'package:ditonton/domain/usecases/get_movie_recommendations.dart';
import 'package:ditonton/domain/usecases/get_watchlist_status.dart';
import 'package:ditonton/domain/usecases/remove_watchlist.dart';
import 'package:ditonton/domain/usecases/save_watchlist.dart';
import 'package:ditonton/presentation/bloc/movie_detail/movie_detail_bloc.dart';
import 'package:ditonton/presentation/bloc/movie_detail/movie_detail_event.dart';
import 'package:ditonton/presentation/bloc/movie_detail/movie_detail_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../dummy_data/dummy_objects.dart';

class MockGetMovieDetail extends Mock implements GetMovieDetail {}

class MockGetMovieRecommendations extends Mock
    implements GetMovieRecommendations {}

class MockGetWatchListStatus extends Mock implements GetWatchListStatus {}

class MockSaveWatchlist extends Mock implements SaveWatchlist {}

class MockRemoveWatchlist extends Mock implements RemoveWatchlist {}

void main() {
  late MovieDetailBloc bloc;
  late MockGetMovieDetail mockGetMovieDetail;
  late MockGetMovieRecommendations mockGetMovieRecommendations;
  late MockGetWatchListStatus mockGetWatchListStatus;
  late MockSaveWatchlist mockSaveWatchlist;
  late MockRemoveWatchlist mockRemoveWatchlist;

  setUp(() {
    mockGetMovieDetail = MockGetMovieDetail();
    mockGetMovieRecommendations = MockGetMovieRecommendations();
    mockGetWatchListStatus = MockGetWatchListStatus();
    mockSaveWatchlist = MockSaveWatchlist();
    mockRemoveWatchlist = MockRemoveWatchlist();

    bloc = MovieDetailBloc(
      getMovieDetail: mockGetMovieDetail,
      getMovieRecommendations: mockGetMovieRecommendations,
      getWatchListStatus: mockGetWatchListStatus,
      saveWatchlist: mockSaveWatchlist,
      removeWatchlist: mockRemoveWatchlist,
    );
  });

  const id = 1;

  blocTest<MovieDetailBloc, MovieDetailState>(
    'emits loading and loaded when detail and recommendations succeed',
    build: () {
      when(
        () => mockGetMovieDetail.execute(id),
      ).thenAnswer((_) async => Right(testMovieDetail));
      when(
        () => mockGetMovieRecommendations.execute(id),
      ).thenAnswer((_) async => Right(testMovieList));
      return bloc;
    },
    act: (bloc) => bloc.add(FetchMovieDetail(id)),
    expect: () => [
      const MovieDetailState(movieState: RequestState.Loading),
      MovieDetailState(
        movie: testMovieDetail,
        recommendations: testMovieList,
        movieState: RequestState.Loaded,
        recommendationState: RequestState.Loaded,
      ),
    ],
  );

  blocTest<MovieDetailBloc, MovieDetailState>(
    'emits loading and error when movie detail fails',
    build: () {
      when(
        () => mockGetMovieDetail.execute(id),
      ).thenAnswer((_) async => Left(ServerFailure('Failed')));
      when(
        () => mockGetMovieRecommendations.execute(id),
      ).thenAnswer((_) async => Right(testMovieList));
      return bloc;
    },
    act: (bloc) => bloc.add(FetchMovieDetail(id)),
    expect: () => [
      const MovieDetailState(movieState: RequestState.Loading),
      const MovieDetailState(
        movieState: RequestState.Error,
        message: 'Failed',
      ),
    ],
  );

  blocTest<MovieDetailBloc, MovieDetailState>(
    'emits recommendation error when recommendations fail',
    build: () {
      when(
        () => mockGetMovieDetail.execute(id),
      ).thenAnswer((_) async => Right(testMovieDetail));
      when(
        () => mockGetMovieRecommendations.execute(id),
      ).thenAnswer((_) async => Left(ServerFailure('Recommendations failed')));
      return bloc;
    },
    act: (bloc) => bloc.add(FetchMovieDetail(id)),
    expect: () => [
      const MovieDetailState(movieState: RequestState.Loading),
      const MovieDetailState(
        movieState: RequestState.Loading,
        recommendationState: RequestState.Error,
        message: 'Recommendations failed',
      ),
    ],
  );

  blocTest<MovieDetailBloc, MovieDetailState>(
    'emits watchlist message and status when adding to watchlist succeeds',
    build: () {
      when(
        () => mockSaveWatchlist.execute(testMovieDetail),
      ).thenAnswer((_) async => const Right('Added to Watchlist'));
      when(() => mockGetWatchListStatus.execute(id)).thenAnswer((_) async => true);
      return bloc;
    },
    act: (bloc) => bloc.add(AddMovieWatchlist(testMovieDetail)),
    expect: () => [
      const MovieDetailState(
        watchlistMessage: 'Added to Watchlist',
        isAddedToWatchlist: true,
      ),
    ],
  );

  blocTest<MovieDetailBloc, MovieDetailState>(
    'emits watchlist error message when adding to watchlist fails',
    build: () {
      when(
        () => mockSaveWatchlist.execute(testMovieDetail),
      ).thenAnswer((_) async => Left(DatabaseFailure('Failed')));
      when(
        () => mockGetWatchListStatus.execute(id),
      ).thenAnswer((_) async => false);
      return bloc;
    },
    act: (bloc) => bloc.add(AddMovieWatchlist(testMovieDetail)),
    expect: () => [
      const MovieDetailState(
        watchlistMessage: 'Failed',
        isAddedToWatchlist: false,
      ),
    ],
  );

  blocTest<MovieDetailBloc, MovieDetailState>(
    'emits watchlist message and status when removing from watchlist succeeds',
    build: () {
      when(
        () => mockRemoveWatchlist.execute(testMovieDetail),
      ).thenAnswer((_) async => const Right('Removed from Watchlist'));
      when(
        () => mockGetWatchListStatus.execute(id),
      ).thenAnswer((_) async => false);
      return bloc;
    },
    act: (bloc) => bloc.add(RemoveMovieWatchlist(testMovieDetail)),
    expect: () => [
      const MovieDetailState(
        watchlistMessage: 'Removed from Watchlist',
        isAddedToWatchlist: false,
      ),
    ],
  );

  blocTest<MovieDetailBloc, MovieDetailState>(
    'emits watchlist status when load watchlist status succeeds',
    build: () {
      when(() => mockGetWatchListStatus.execute(id)).thenAnswer((_) async => true);
      return bloc;
    },
    act: (bloc) => bloc.add(LoadWatchlistStatus(id)),
    expect: () => [const MovieDetailState(isAddedToWatchlist: true)],
  );
}
