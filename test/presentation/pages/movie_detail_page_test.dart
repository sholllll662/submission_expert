import 'package:bloc_test/bloc_test.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/genre.dart';
import 'package:ditonton/domain/entities/movie.dart';
import 'package:ditonton/domain/entities/movie_detail.dart';
import 'package:ditonton/presentation/bloc/movie_detail/movie_detail_bloc.dart';
import 'package:ditonton/presentation/bloc/movie_detail/movie_detail_event.dart';
import 'package:ditonton/presentation/bloc/movie_detail/movie_detail_state.dart';
import 'package:ditonton/presentation/pages/movie_detail_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockMovieDetailBloc extends MockBloc<MovieDetailEvent, MovieDetailState>
    implements MovieDetailBloc {}

void main() {
  late MockMovieDetailBloc mockMovieDetailBloc;

  setUp(() {
    mockMovieDetailBloc = MockMovieDetailBloc();
  });

  Widget makeTestableWidget(Widget body) {
    return MaterialApp(
      home: BlocProvider<MovieDetailBloc>.value(
        value: mockMovieDetailBloc,
        child: body,
      ),
    );
  }

  final testMovieDetail = MovieDetail(
    adult: false,
    backdropPath: 'backdropPath',
    genres: [Genre(id: 1, name: 'Action')],
    id: 1,
    originalTitle: 'originalTitle',
    overview: 'overview',
    posterPath: 'posterPath',
    releaseDate: 'releaseDate',
    runtime: 120,
    title: 'title',
    voteAverage: 1,
    voteCount: 1,
  );

  final testMovie = Movie(
    adult: false,
    backdropPath: '/path.jpg',
    genreIds: [1, 2],
    id: 1,
    originalTitle: 'title',
    overview: 'overview',
    popularity: 1,
    posterPath: '/path.jpg',
    releaseDate: '2025-01-01',
    title: 'title',
    video: false,
    voteAverage: 1,
    voteCount: 1,
  );

  final testMovieList = <Movie>[testMovie];

  testWidgets(
    'Watchlist button should display add icon when movie not added to watchlist',
    (WidgetTester tester) async {
      when(() => mockMovieDetailBloc.state).thenReturn(
        MovieDetailState(
          movie: testMovieDetail,
          recommendations: testMovieList,
          movieState: RequestState.Loaded,
          recommendationState: RequestState.Loaded,
          isAddedToWatchlist: false,
        ),
      );

      await tester.pumpWidget(makeTestableWidget(MovieDetailPage(id: 1)));

      expect(find.byIcon(Icons.add), findsOneWidget);
    },
  );

  testWidgets(
    'Watchlist button should display check icon when movie added to watchlist',
    (WidgetTester tester) async {
      when(() => mockMovieDetailBloc.state).thenReturn(
        MovieDetailState(
          movie: testMovieDetail,
          recommendations: testMovieList,
          movieState: RequestState.Loaded,
          recommendationState: RequestState.Loaded,
          isAddedToWatchlist: true,
        ),
      );

      await tester.pumpWidget(makeTestableWidget(MovieDetailPage(id: 1)));

      expect(find.byIcon(Icons.check), findsOneWidget);
    },
  );

  testWidgets('Page should display progress bar when loading', (
    WidgetTester tester,
  ) async {
    when(
      () => mockMovieDetailBloc.state,
    ).thenReturn(const MovieDetailState(movieState: RequestState.Loading));

    await tester.pumpWidget(makeTestableWidget(MovieDetailPage(id: 1)));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('Page should display text when error', (
    WidgetTester tester,
  ) async {
    when(() => mockMovieDetailBloc.state).thenReturn(
      const MovieDetailState(
        movieState: RequestState.Error,
        message: 'Error message',
      ),
    );

    await tester.pumpWidget(makeTestableWidget(MovieDetailPage(id: 1)));

    expect(find.text('Error message'), findsOneWidget);
  });
}
