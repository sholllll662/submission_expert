import 'package:ditonton/presentation/bloc/popular_tv/popular_tv_bloc.dart';
import 'package:ditonton/presentation/bloc/popular_tv/popular_tv_state.dart';
import 'package:ditonton/presentation/bloc/popular_tv/popular_tv_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ditonton/presentation/widgets/tv_card_list.dart';

class PopularTvPage extends StatefulWidget {
  static const ROUTE_NAME = '/popular-tv';

  @override
  _PopularTvPageState createState() => _PopularTvPageState();
}

class _PopularTvPageState extends State<PopularTvPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<PopularTvBloc>().add(FetchPopularTv()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Popular TV')),
      body: BlocBuilder<PopularTvBloc, PopularTvState>(
        builder: (context, state) {
          if (state is PopularTvLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (state is PopularTvLoaded) {
            return ListView.builder(
              itemCount: state.tvList.length,
              itemBuilder: (context, index) {
                final tv = state.tvList[index];
                return TvCard(tv);
              },
            );
          } else if (state is PopularTvError) {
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
