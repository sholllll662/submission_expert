import 'package:ditonton/data/datasources/tv_remote_data_source.dart';
import 'package:ditonton/data/models/tv_model.dart';
import 'package:ditonton/data/models/tv_detail_model.dart';
import 'package:ditonton/common/exception.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mockito/mockito.dart';

import '../../helpers/test_helper.mocks.dart';
import '../../json_reader.dart';

void main() {
  late TvRemoteDataSourceImpl dataSource;
  late MockHttpClient mockHttpClient;

  setUp(() {
    mockHttpClient = MockHttpClient();
    dataSource = TvRemoteDataSourceImpl(client: mockHttpClient);
  });

  const tId = 1;

  // =======================
  // ON AIR
  // =======================
  test('should return list of TvModel when response 200', () async {
    when(mockHttpClient.get(any)).thenAnswer(
      (_) async => http.Response(readJson('dummy_data/on_air.json'), 200),
    );

    final result = await dataSource.getOnAirTv();

    expect(result, isA<List<TvModel>>());
  });

  test('should throw ServerException when response != 200', () async {
    when(
      mockHttpClient.get(any),
    ).thenAnswer((_) async => http.Response('Not Found', 404));

    expect(() => dataSource.getOnAirTv(), throwsA(isA<ServerException>()));
  });

  // =======================
  // POPULAR
  // =======================
  test('should return popular tv', () async {
    when(mockHttpClient.get(any)).thenAnswer(
      (_) async => http.Response(readJson('dummy_data/popular_tv.json'), 200),
    );

    final result = await dataSource.getPopularTv();

    expect(result, isA<List<TvModel>>());
  });

  // =======================
  // TOP RATED
  // =======================
  test('should return top rated tv', () async {
    when(mockHttpClient.get(any)).thenAnswer(
      (_) async => http.Response(readJson('dummy_data/top_rated_tv.json'), 200),
    );

    final result = await dataSource.getTopRatedTv();

    expect(result, isA<List<TvModel>>());
  });

  // =======================
  // DETAIL
  // =======================
  test('should return tv detail', () async {
    when(mockHttpClient.get(any)).thenAnswer(
      (_) async => http.Response(readJson('dummy_data/tv_detail.json'), 200),
    );

    final result = await dataSource.getTvDetail(tId);

    expect(result, isA<TvDetailResponse>());
  });

  // =======================
  // RECOMMENDATIONS
  // =======================
  test('should return tv recommendations', () async {
    when(mockHttpClient.get(any)).thenAnswer(
      (_) async =>
          http.Response(readJson('dummy_data/tv_recommendations.json'), 200),
    );

    final result = await dataSource.getTvRecommendations(tId);

    expect(result, isA<List<TvModel>>());
  });

  // =======================
  // SEARCH
  // =======================
  test('should return search result', () async {
    when(mockHttpClient.get(any)).thenAnswer(
      (_) async => http.Response(readJson('dummy_data/search_tv.json'), 200),
    );

    final result = await dataSource.searchTv('test');

    expect(result, isA<List<TvModel>>());
  });
}
