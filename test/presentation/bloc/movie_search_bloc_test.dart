import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/domain/usecases/search_movies.dart';
import 'package:ditonton/presentation/bloc/movie_search/movie_search_bloc.dart';
import 'package:ditonton/presentation/bloc/movie_search/movie_search_event.dart';
import 'package:ditonton/presentation/bloc/movie_search/movie_search_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../dummy_data/dummy_objects.dart';

class MockSearchMovies extends Mock implements SearchMovies {}

void main() {
  late MovieSearchBloc bloc;
  late MockSearchMovies mockSearchMovies;

  setUp(() {
    mockSearchMovies = MockSearchMovies();
    bloc = MovieSearchBloc(mockSearchMovies);
  });

  const query = 'spiderman';

  blocTest<MovieSearchBloc, MovieSearchState>(
    'emits loading and loaded when search succeeds',
    build: () {
      when(
        () => mockSearchMovies.execute(query),
      ).thenAnswer((_) async => Right(testMovieList));
      return bloc;
    },
    act: (bloc) => bloc.add(OnMovieQueryChanged(query)),
    expect: () => [MovieSearchLoading(), MovieSearchLoaded(testMovieList)],
  );

  blocTest<MovieSearchBloc, MovieSearchState>(
    'emits loading and error when search fails',
    build: () {
      when(
        () => mockSearchMovies.execute(query),
      ).thenAnswer((_) async => Left(ServerFailure('Server Failure')));
      return bloc;
    },
    act: (bloc) => bloc.add(OnMovieQueryChanged(query)),
    expect: () => [MovieSearchLoading(), MovieSearchError('Server Failure')],
  );
}
