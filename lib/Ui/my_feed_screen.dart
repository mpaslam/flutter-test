import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:machinetestt/Bloc/GetMyFeed/get_my_feed_bloc.dart';
import 'package:machinetestt/widget/custom_app_bar.dart';
import 'package:machinetestt/widget/post_card.dart';
import 'package:machinetestt/Utils/app_colors.dart';


class MyFeedPage extends StatefulWidget {
  const MyFeedPage({super.key});

  @override
  State<MyFeedPage> createState() => _MyFeedPageState();
}

class _MyFeedPageState extends State<MyFeedPage> {
  @override
void initState() {
  super.initState();
  context.read<GetMyFeedBloc>().add(FetchGetMyFeedEvent());
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(title: 'My Feed'),
      body: BlocBuilder<GetMyFeedBloc, GetMyFeedState>(
        builder: (context, state) {
          if (state is GetMyFeedLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is GetMyFeedError) {
            return Center(child: Text(state.message));
          }
          if (state is GetMyFeedLoaded) {
            return ListView.builder(
              itemCount: state.getMyFeedModel.results.length,
              itemBuilder: (context, index) {
                final post = state.getMyFeedModel.results[index];
                return PostCard(post: post);
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}