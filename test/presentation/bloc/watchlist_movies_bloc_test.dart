import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/usecases/get_watchlist_movies.dart';
import 'package:ditonton/presentation/bloc/watchlist_movies/watchlist_movies_bloc.dart';
import 'package:ditonton/presentation/bloc/watchlist_movies/watchlist_movies_event.dart';
import 'package:ditonton/presentation/bloc/watchlist_movies/watchlist_movies_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../dummy_data/dummy_objects.dart';

class MockGetWatchlistMovies extends Mock implements GetWatchlistMovies {}

void main() {
  late WatchlistMoviesBloc bloc;
  late MockGetWatchlistMovies mockGetWatchlistMovies;

  setUp(() {
    mockGetWatchlistMovies = MockGetWatchlistMovies();
    bloc = WatchlistMoviesBloc(mockGetWatchlistMovies);
  });

  blocTest<WatchlistMoviesBloc, WatchlistMoviesState>(
    'emits loading and loaded when fetch watchlist succeeds',
    build: () {
      when(
        () => mockGetWatchlistMovies.execute(),
      ).thenAnswer((_) async => Right([testWatchlistMovie]));
      return bloc;
    },
    act: (bloc) => bloc.add(FetchWatchlistMovies()),
    expect: () => [
      const WatchlistMoviesState(state: RequestState.Loading),
      WatchlistMoviesState(
        state: RequestState.Loaded,
        movies: [testWatchlistMovie],
      ),
    ],
  );

  blocTest<WatchlistMoviesBloc, WatchlistMoviesState>(
    'emits loading and error when fetch watchlist fails',
    build: () {
      when(
        () => mockGetWatchlistMovies.execute(),
      ).thenAnswer((_) async => Left(ServerFailure("Can't get data")));
      return bloc;
    },
    act: (bloc) => bloc.add(FetchWatchlistMovies()),
    expect: () => [
      const WatchlistMoviesState(state: RequestState.Loading),
      const WatchlistMoviesState(
        state: RequestState.Error,
        message: "Can't get data",
      ),
    ],
  );
}
