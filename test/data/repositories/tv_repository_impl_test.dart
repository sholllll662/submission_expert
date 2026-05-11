import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:ditonton/data/models/tv_model.dart';
import 'package:ditonton/data/models/tv_table.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/domain/entities/tv_detail.dart';
import 'package:ditonton/data/repositories/tv_repository_impl.dart';
import 'package:ditonton/common/exception.dart';
import 'package:ditonton/common/failure.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../helpers/test_helper.mocks.dart';

void main() {
  late TvRepositoryImpl repository;
  late MockTvRemoteDataSource mockRemoteDataSource;
  late MockTvLocalDataSource mockLocalDataSource;

  setUp(() {
    mockRemoteDataSource = MockTvRemoteDataSource();
    mockLocalDataSource = MockTvLocalDataSource();

    repository = TvRepositoryImpl(
      remoteDataSource: mockRemoteDataSource,
      localDataSource: mockLocalDataSource,
    );
  });

  final tTvModel = TvModel(
    backdropPath: '/path.jpg',
    genreIds: [1, 2],
    id: 1,
    originalName: 'Original Name',
    overview: 'Overview',
    popularity: 1.0,
    posterPath: '/path.jpg',
    firstAirDate: '2020-01-01',
    name: 'Test',
    voteAverage: 8.0,
    voteCount: 100,
  );

  final tTv = Tv(
    backdropPath: '/path.jpg',
    genreIds: [1, 2],
    id: 1,
    originalName: 'Original Name',
    overview: 'Overview',
    popularity: 1.0,
    posterPath: '/path.jpg',
    firstAirDate: '2020-01-01',
    name: 'Test',
    voteAverage: 8.0,
    voteCount: 100,
  );

  final tTvList = <TvModel>[tTvModel];

  final tTvDetail = TvDetail(
    backdropPath: '/path.jpg',
    genres: [],
    id: 1,
    originalName: 'Original Name',
    overview: 'Overview',
    posterPath: '/path.jpg',
    firstAirDate: '2020-01-01',
    name: 'Test',
    voteAverage: 8.0,
    voteCount: 100,
    numberOfEpisodes: 10,
    numberOfSeasons: 1,
  );

  // =========================
  // GET ON AIR
  // =========================
  test('should return tv list when remote call success', () async {
    when(mockRemoteDataSource.getOnAirTv()).thenAnswer((_) async => tTvList);

    final result = await repository.getOnAirTv();

    final data = result.getOrElse(() => []);
    expect(data.length, 1);
    expect(data.first.id, tTv.id);
  });

  test('should return server failure when server exception', () async {
    when(mockRemoteDataSource.getOnAirTv()).thenThrow(ServerException());

    final result = await repository.getOnAirTv();

    expect(result, Left(ServerFailure('')));
  });

  test('should return connection failure when socket exception', () async {
    when(
      mockRemoteDataSource.getOnAirTv(),
    ).thenThrow(SocketException('Failed'));

    final result = await repository.getOnAirTv();

    expect(result, Left(ConnectionFailure('Failed to connect to the network')));
  });

  // =========================
  // GET POPULAR
  // =========================
  test('should return popular tv', () async {
    when(mockRemoteDataSource.getPopularTv()).thenAnswer((_) async => tTvList);

    final result = await repository.getPopularTv();

    final data = result.getOrElse(() => []);
    expect(data.length, 1);
    expect(data.first.id, tTv.id);
  });

  // =========================
  // GET TOP RATED
  // =========================
  test('should return top rated tv', () async {
    when(mockRemoteDataSource.getTopRatedTv()).thenAnswer((_) async => tTvList);

    final result = await repository.getTopRatedTv();

    final data = result.getOrElse(() => []);
    expect(data.length, 1);
    expect(data.first.id, tTv.id);
  });

  // =========================
  // DETAIL
  // =========================
  test('should return tv detail', () async {
    when(mockRemoteDataSource.getTvDetail(1)).thenThrow(ServerException());

    final result = await repository.getTvDetail(1);

    expect(result, Left(ServerFailure('')));
  });

  // =========================
  // RECOMMENDATION
  // =========================
  test('should return tv recommendations', () async {
    when(
      mockRemoteDataSource.getTvRecommendations(1),
    ).thenAnswer((_) async => tTvList);

    final result = await repository.getTvRecommendations(1);

    final data = result.getOrElse(() => []);
    expect(data.length, 1);
    expect(data.first.id, tTv.id);
  });

  // =========================
  // SEARCH
  // =========================
  test('should return search result', () async {
    when(
      mockRemoteDataSource.searchTv('test'),
    ).thenAnswer((_) async => tTvList);

    final result = await repository.searchTv('test');

    final data = result.getOrElse(() => []);
    expect(data.length, 1);
    expect(data.first.id, tTv.id);
  });

  // =========================
  // WATCHLIST SAVE
  // =========================
  test('should return success when save watchlist success', () async {
    when(
      mockLocalDataSource.insertWatchlist(any),
    ).thenAnswer((_) async => 'Added to Watchlist');

    final result = await repository.saveWatchlistTv(tTvDetail);

    expect(result, Right('Added to Watchlist'));
  });

  test('should return failure when save watchlist failed', () async {
    when(
      mockLocalDataSource.insertWatchlist(any),
    ).thenThrow(DatabaseException('Failed'));

    final result = await repository.saveWatchlistTv(tTvDetail);

    expect(result, Left(DatabaseFailure('Failed')));
  });

  // =========================
  // WATCHLIST REMOVE
  // =========================
  test('should return success when remove watchlist success', () async {
    when(
      mockLocalDataSource.removeWatchlist(any),
    ).thenAnswer((_) async => 'Removed');

    final result = await repository.removeWatchlistTv(tTvDetail);

    expect(result, Right('Removed'));
  });

  // =========================
  // WATCHLIST STATUS
  // =========================
  test('should return true when tv added to watchlist', () async {
    when(mockLocalDataSource.getTvById(1)).thenAnswer(
      (_) async => TvTable(
        id: 1,
        name: 'Test',
        overview: 'Overview',
        posterPath: '/path.jpg',
      ),
    );

    final result = await repository.isAddedToWatchlistTv(1);

    expect(result, true);
  });

  // =========================
  // GET WATCHLIST
  // =========================
  test('should return watchlist tv', () async {
    when(mockLocalDataSource.getWatchlistTv()).thenAnswer(
      (_) async => [
        TvTable(
          id: 1,
          name: 'Test',
          overview: 'Overview',
          posterPath: '/path.jpg',
        ),
      ],
    );

    final result = await repository.getWatchlistTv();

    expect(result.isRight(), true);
  });
}
