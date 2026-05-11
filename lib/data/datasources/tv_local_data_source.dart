import 'package:ditonton/data/datasources/db/database_helper.dart';
import 'package:ditonton/data/models/tv_table.dart';

abstract class TvLocalDataSource {
  Future<String> insertWatchlist(TvTable tv);
  Future<String> removeWatchlist(TvTable tv);
  Future<TvTable?> getTvById(int id);
  Future<List<TvTable>> getWatchlistTv();
}

class TvLocalDataSourceImpl implements TvLocalDataSource {
  final DatabaseHelper databaseHelper;

  TvLocalDataSourceImpl({required this.databaseHelper});

  @override
  Future<String> insertWatchlist(TvTable tv) async {
    await databaseHelper.insertWatchlistTv(tv);
    return 'Added to Watchlist';
  }

  @override
  Future<String> removeWatchlist(TvTable tv) async {
    await databaseHelper.removeWatchlistTv(tv);
    return 'Removed from Watchlist';
  }

  @override
  Future<TvTable?> getTvById(int id) async {
    final result = await databaseHelper.getTvById(id);
    if (result != null) {
      return TvTable.fromMap(result);
    }
    return null;
  }

  @override
  Future<List<TvTable>> getWatchlistTv() async {
    final db = await databaseHelper.database;
    final result = await db!.query('watchlist_tv');

    return result.map((data) => TvTable.fromMap(data)).toList();
  }
}
