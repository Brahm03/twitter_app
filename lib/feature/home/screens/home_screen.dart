import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/consts/app_colors.dart';
import '../../../core/consts/app_icons.dart';
import '../../../core/widgets/app_bottom_navigation.dart';
import '../../../core/utils/app_router.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';
import '../widgets/create_post_bottom_sheet.dart';
import '../widgets/home_top_bar.dart';
import '../widgets/tweet_card.dart';
import '../widgets/tweet_composer_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static final List<Map<String, dynamic>> _tweets = [
    {
      'avatar': 'A',
      'avatarColor': const Color(0xFF1D9BF0),
      'name': 'Alex Johnson',
      'handle': '@alexdev',
      'content':
          'Building a clean Flutter UI is easier when the design system is simple and reusable.',
      'tagline': 'Today tip: keep widgets small and focused.',
      'comments': '24',
      'reposts': '18',
      'likes': '320',
      'shares': '8',
    },
    {
      'avatar': 'M',
      'avatarColor': const Color(0xFF00BA7C),
      'name': 'Maya Chen',
      'handle': '@productmaya',
      'content':
          'This mock timeline stays lightweight: no animation, clean spacing, and strong contrast.',
      'tagline': 'Simple UI can still feel polished.',
      'comments': '11',
      'reposts': '9',
      'likes': '201',
      'shares': '5',
    },
    {
      'avatar': 'R',
      'avatarColor': const Color(0xFFF59E0B),
      'name': 'Rashid Karim',
      'handle': '@rashidux',
      'content':
          'Named routes make navigation predictable when your app starts growing feature by feature.',
      'tagline': 'Architecture matters even for UI-first projects.',
      'comments': '36',
      'reposts': '22',
      'likes': '410',
      'shares': '13',
    },
  ];

  void _showCreatePostSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (_) => const CreatePostBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        return Scaffold(
          appBar: const HomeTopBar(),
          backgroundColor: AppColors.scaffoldBackground,
          body: ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
            itemCount: _tweets.length + 1,
            separatorBuilder: (_, __) => const SizedBox(height: 14),
            itemBuilder: (context, index) {
              if (index == 0) {
                return const TweetComposerCard();
              }

              final tweet = _tweets[index - 1];

              return TweetCard(
                tweet: tweet,
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    AppRouter.tweetDetails,
                    arguments: tweet,
                  );
                },
              );
            },
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () => _showCreatePostSheet(context),
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            child: const Icon(AppIcons.tweet),
          ),
          bottomNavigationBar: AppBottomNavigation(
            currentIndex: state.selectedIndex,
            onTap: context.read<HomeCubit>().changeTab,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(AppIcons.home),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(AppIcons.search),
                label: 'Search',
              ),
              BottomNavigationBarItem(
                icon: Icon(AppIcons.spaces),
                label: 'Spaces',
              ),
              BottomNavigationBarItem(
                icon: Icon(AppIcons.notifications),
                label: 'Alerts',
              ),
              BottomNavigationBarItem(
                icon: Icon(AppIcons.messages),
                label: 'Messages',
              ),
            ],
          ),
        );
      },
    );
  }
}
