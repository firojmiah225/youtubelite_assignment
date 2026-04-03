
import 'package:flutter/material.dart';
import 'package:youtubelite/prasentation/sceen/home/widget/youtube-tile.dart';

import '../../../core/contains/app_colors.dart';
import '../../../core/contains/apps_string.dart';
import '../../../core/contains/youtube_urls.dart';
import '../youtube/youtube_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void _openUrl(String title, String url) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => YoutubeScreen(title: title, url: url),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundDark,
        title: Row(
          spacing: 7,
          children: [
            Container(
              width: 35,
              height: 25,
              decoration: BoxDecoration(
                color: AppColors.youtubePrimary,
                borderRadius: .circular(8),
              ),
              child: Icon(Icons.play_arrow, color: Colors.white),
            ),
            Text(
              AppStrings.appName,
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: .bold,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.search, color: Colors.white),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.notifications, color: Colors.white),
          ),
        ],
      ),
      body: ListView(
        children: [
          _buildSectionHeader(AppStrings.sectionBrowse),
          YoutubeNavTile(
            icon: Icons.home_rounded,
            label: AppStrings.navHome,
            onTap: () => _openUrl(AppStrings.navHome, YoutubeUrls.home),
          ),
          SizedBox(height: 5),
          YoutubeNavTile(
            icon: Icons.slideshow_rounded,
            label: AppStrings.navShorts,
            onTap: () => _openUrl(AppStrings.navShorts, YoutubeUrls.shorts),
          ),
          SizedBox(height: 5),
          YoutubeNavTile(
            icon: Icons.subscriptions_rounded,
            label: AppStrings.navSubscriptions,
            onTap: () => _openUrl(
              AppStrings.navSubscriptions,
              YoutubeUrls.subscriptions,
            ),
          ),
          SizedBox(height: 5),
          YoutubeNavTile(
            icon: Icons.explore_rounded,
            label: AppStrings.navExplore,
            onTap: () => _openUrl(AppStrings.navExplore, YoutubeUrls.explore),
          ),
          SizedBox(height: 5),
          YoutubeNavTile(
            icon: Icons.trending_up_rounded,
            label: AppStrings.navTrending,
            onTap: () => _openUrl(AppStrings.navTrending, YoutubeUrls.trending),
          ),
          SizedBox(height: 5),
          Divider(
            color: AppColors.divider,
            height: 1,
            indent: 18,
            endIndent: 18,
          ),
          SizedBox(height: 5),
          _buildSectionHeader(AppStrings.sectionLibrary),
          YoutubeNavTile(
            icon: Icons.history_rounded,
            label: AppStrings.navHistory,
            onTap: () => _openUrl(AppStrings.navHistory, YoutubeUrls.history),
          ),
          SizedBox(height: 5),
          YoutubeNavTile(
            icon: Icons.watch_later_outlined,
            label: AppStrings.navWatchLater,
            onTap: () =>
                _openUrl(AppStrings.navWatchLater, YoutubeUrls.watchLater),
          ),
          SizedBox(height: 5),
          YoutubeNavTile(
            icon: Icons.thumb_up_outlined,
            label: AppStrings.navLikedVideos,
            onTap: () =>
                _openUrl(AppStrings.navLikedVideos, YoutubeUrls.likedVideos),
          ),
          SizedBox(height: 5),
          Divider(
            color: AppColors.divider,
            height: 1,
            indent: 18,
            endIndent: 18,
          ),
          _buildSectionHeader(AppStrings.sectionMore),
          YoutubeNavTile(
            icon: Icons.settings_outlined,
            label: AppStrings.navSettings,
            onTap: () => _openUrl(AppStrings.navSettings, YoutubeUrls.settings),
          ),
          SizedBox(height: 5),
          YoutubeNavTile(
            icon: Icons.help_outline_rounded,
            label: AppStrings.navHelp,
            onTap: () => _openUrl(AppStrings.navHelp, YoutubeUrls.help),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 15, top: 15, bottom: 15),
      child: Text(
        title,
        style: TextStyle(
          color: AppColors.textHint,
          fontSize: 13,
          fontWeight: .w600,
        ),
      ),
    );
  }
}
