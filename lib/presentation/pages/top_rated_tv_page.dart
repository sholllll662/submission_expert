import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:ditonton/presentation/bloc/top_rated_tv/top_rated_tv_bloc.dart';
import 'package:ditonton/presentation/bloc/top_rated_tv/top_rated_tv_event.dart';
import 'package:ditonton/presentation/bloc/top_rated_tv/top_rated_tv_state.dart';
import 'package:ditonton/presentation/widgets/tv_card_list.dart';

class TopRatedTvPage extends StatefulWidget {
  static const ROUTE_NAME = '/top-rated-tv';

  @override
  _TopRatedTvPageState createState() => _TopRatedTvPageState();
}

class _TopRatedTvPageState extends State<TopRatedTvPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => context.read<TopRatedTvBloc>().add(FetchTopRatedTv()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Top Rated TV')),
      body: BlocBuilder<TopRatedTvBloc, TopRatedTvState>(
        builder: (context, state) {
          if (state is TopRatedTvLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (state is TopRatedTvLoaded) {
            return ListView.builder(
              itemCount: state.tvList.length,
              itemBuilder: (context, index) {
                final tv = state.tvList[index];
                return TvCard(tv);
              },
            );
          } else if (state is TopRatedTvError) {
            return Center(
              key: Key('error_message'),
              child: Text(state.message),
            );
          } else {
            return Container();
          }
        },
      ),
    );
  }
}
