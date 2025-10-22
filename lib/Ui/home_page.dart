import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:machinetestt/Bloc/GetHomeData/get_home_data_bloc.dart';
import 'package:machinetestt/Ui/create_feed.dart';
import 'package:machinetestt/Ui/my_feed_screen.dart';
import 'package:machinetestt/widget/filter_chips.dart';
import 'package:machinetestt/widget/home_header.dart';
import 'package:machinetestt/widget/post_card.dart';
import 'package:machinetestt/Utils/app_colors.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
@override
void initState() {
  super.initState();
  context.read<GetHomeDataBloc>().add(FetchGetHomeDataEvent());
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
         Navigator.push(context, MaterialPageRoute(builder: (context) => const AddFeedPage()));
        },
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: SafeArea(
        child: BlocBuilder<GetHomeDataBloc, GetHomeDataState>(
          builder: (context, state) {
            if (state is GetHomeDataLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is GetHomeDataError) {
              return Center(child: Text(state.message));
            }
            if (state is GetHomeDataLoaded) {
              return ListView(
                padding: EdgeInsets.symmetric(vertical: 20.h),
                children: [
                  HomeHeader(
                    onProfileTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const MyFeedPage(),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 25.h),
                  const FilterChips(),
                  SizedBox(height: 15.h),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: state.getHomeDataModel.results.length,
                    itemBuilder: (context, index) {
                      final post = state.getHomeDataModel.results[index];
                      return PostCard(post: post);
                    },
                  ),
                ],
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}