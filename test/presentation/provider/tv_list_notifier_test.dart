import 'package:dartz/dartz.dart';
import 'package:ditonton/common/failure.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/presentation/provider/tv_list_notifier.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';

import '../../helpers/test_helper.mocks.dart';

void main() {
  late TvListNotifier notifier;
  late MockGetOnAirTv mockGetOnAirTv;
  late MockGetPopularTv mockGetPopularTv;
  late MockGetTopRatedTv mockGetTopRatedTv;

  setUp(() {
    mockGetOnAirTv = MockGetOnAirTv();
    mockGetPopularTv = MockGetPopularTv();
    mockGetTopRatedTv = MockGetTopRatedTv();

    notifier = TvListNotifier(
      getOnAirTv: mockGetOnAirTv,
      getPopularTv: mockGetPopularTv,
      getTopRatedTv: mockGetTopRatedTv,
    );
  });

  final tTvList = <Tv>[];

  // =========================
  // ON AIR
  // =========================
  test('should change state to Loading when usecase called', () async {
    when(mockGetOnAirTv.execute()).thenAnswer((_) async => Right(tTvList));

    notifier.fetchOnAirTv();

    expect(notifier.onAirState, RequestState.Loading);
  });

  test('should return data when success', () async {
    when(mockGetOnAirTv.execute()).thenAnswer((_) async => Right(tTvList));

    await notifier.fetchOnAirTv();

    expect(notifier.onAirState, RequestState.Loaded);
    expect(notifier.onAirTv, tTvList);
  });

  test('should return error when failed', () async {
    when(
      mockGetOnAirTv.execute(),
    ).thenAnswer((_) async => Left(ServerFailure('Error')));

    await notifier.fetchOnAirTv();

    expect(notifier.onAirState, RequestState.Error);
    expect(notifier.message, 'Error');
  });

  // =========================
  // POPULAR
  // =========================
  test('should fetch popular tv', () async {
    when(mockGetPopularTv.execute()).thenAnswer((_) async => Right(tTvList));

    await notifier.fetchPopularTv();

    expect(notifier.popularState, RequestState.Loaded);
  });

  // =========================
  // TOP RATED
  // =========================
  test('should fetch top rated tv', () async {
    when(mockGetTopRatedTv.execute()).thenAnswer((_) async => Right(tTvList));

    await notifier.fetchTopRatedTv();

    expect(notifier.topRatedState, RequestState.Loaded);
  });
}
