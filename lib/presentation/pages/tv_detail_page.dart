import 'package:cached_network_image/cached_network_image.dart';
import 'package:ditonton/common/constants.dart';
import 'package:ditonton/domain/entities/genre.dart';
import 'package:ditonton/domain/entities/tv.dart';
import 'package:ditonton/domain/entities/tv_detail.dart';
import 'package:ditonton/presentation/bloc/tv_detail/tv_detail_bloc.dart';
import 'package:ditonton/presentation/bloc/tv_detail/tv_detail_event.dart';
import 'package:ditonton/presentation/bloc/tv_detail/tv_detail_state.dart';
import 'package:ditonton/common/state_enum.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:provider/provider.dart';

class TvDetailPage extends StatefulWidget {
  static const ROUTE_NAME = '/tv-detail';

  final int id;
  TvDetailPage({required this.id});

  @override
  _TvDetailPageState createState() => _TvDetailPageState();
}

class _TvDetailPageState extends State<TvDetailPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<TvDetailBloc>()
        ..add(FetchTvDetail(widget.id))
        ..add(LoadTvWatchlistStatus(widget.id));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('TV Detail')),
      body: BlocBuilder<TvDetailBloc, TvDetailState>(
        builder: (context, state) {
          if (state.tvState == RequestState.Loading) {
            return Center(child: CircularProgressIndicator());
          } else if (state.tvState == RequestState.Loaded) {
            return SafeArea(
              child: DetailContent(
                state.tv!,
                state.recommendations,
                state.isAddedToWatchlist,
              ),
            );
          } else {
            return Text(state.message);
          }
        },
      ),
    );
  }
}

class DetailContent extends StatelessWidget {
  final TvDetail tv;
  final List<Tv> recommendations;
  final bool isAddedWatchlist;

  DetailContent(this.tv, this.recommendations, this.isAddedWatchlist);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Stack(
      children: [
        CachedNetworkImage(
          imageUrl: '$BASE_IMAGE_URL${tv.posterPath}',
          width: screenWidth,
        ),
        Container(
          margin: const EdgeInsets.only(top: 56),
          child: DraggableScrollableSheet(
            minChildSize: 0.25,
            builder: (context, controller) {
              return Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: kRichBlack,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                ),
                child: ListView(
                  controller: controller,
                  children: [
                    Text(tv.name, style: kHeading5),

                    FilledButton(
                      onPressed: () async {
                        final bloc = context.read<TvDetailBloc>();

                        if (!isAddedWatchlist) {
                          bloc.add(AddTvWatchlist(tv));
                        } else {
                          bloc.add(RemoveTvWatchlist(tv));
                        }

                        await Future.delayed(Duration(milliseconds: 300));

                        final message = bloc.state.watchlistMessage;
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text(message)));
                      },
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          isAddedWatchlist
                              ? Icon(Icons.check)
                              : Icon(Icons.add),
                          Text('Watchlist'),
                        ],
                      ),
                    ),

                    Text(_showGenres(tv.genres)),

                    /// 🔥 BONUS NILAI (season & episode)
                    Text('Seasons: ${tv.numberOfSeasons}'),
                    Text('Episodes: ${tv.numberOfEpisodes}'),

                    Row(
                      children: [
                        RatingBarIndicator(
                          rating: tv.voteAverage / 2,
                          itemCount: 5,
                          itemBuilder: (context, index) =>
                              Icon(Icons.star, color: kMikadoYellow),
                          itemSize: 24,
                        ),
                        Text('${tv.voteAverage}'),
                      ],
                    ),

                    SizedBox(height: 16),
                    Text('Overview', style: kHeading6),
                    Text(tv.overview),

                    SizedBox(height: 16),
                    Text('Recommendations', style: kHeading6),

                    SizedBox(
                      height: 150,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: recommendations.length,
                        itemBuilder: (context, index) {
                          final rec = recommendations[index];
                          return InkWell(
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                TvDetailPage.ROUTE_NAME,
                                arguments: rec.id,
                              );
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(4),
                              child: CachedNetworkImage(
                                imageUrl: '$BASE_IMAGE_URL${rec.posterPath}',
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  String _showGenres(List<Genre> genres) {
    return genres.map((g) => g.name).join(', ');
  }
}
