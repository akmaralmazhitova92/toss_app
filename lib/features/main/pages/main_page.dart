import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:toss_app/core/constants/app_colors.dart';
import 'package:toss_app/features/analytics/pages/analytics_page.dart';
import 'package:toss_app/features/history/pages/history_page.dart';
import 'package:toss_app/features/settings/pages/settings_page.dart';
import 'package:toss_app/features/toss/pages/toss_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key, this.snackBarMessage, this.snackBarColor});
  final String? snackBarMessage;
  final Color? snackBarColor;

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;
  @override
  void initState() {
    super.initState();
    if (widget.snackBarMessage != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _showSnackBar(widget.snackBarMessage!, widget.snackBarColor );
      });
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _currentIndex = index; 
          });
        },
        children: [TossPage(), HistoryPage(), AnalyticsPage(), SettingsPage()],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(40.0),
          child: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            currentIndex: _currentIndex, 
            onTap: (index) {
              _pageController.jumpToPage(
                index,
              ); 
            },
            backgroundColor: AppColors.bg,
            selectedItemColor: AppColors.white,
            unselectedItemColor: AppColors.gray,

            items: [
              BottomNavigationBarItem(
                label: 'Toss',
                icon: SvgPicture.asset(
                  'assets/icons/coin.svg',
                  colorFilter: ColorFilter.mode(
                    _currentIndex == 0 ? AppColors.white : AppColors.gray,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              BottomNavigationBarItem(
                label: 'History',
                icon: SvgPicture.asset(
                  'assets/icons/history.svg',

                  colorFilter: ColorFilter.mode(
                    _currentIndex == 1 ? AppColors.white : AppColors.gray,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              BottomNavigationBarItem(
                label: 'Analytics',
                icon: SvgPicture.asset(
                  'assets/icons/analytics.svg',
                  colorFilter: ColorFilter.mode(
                    _currentIndex == 2 ? AppColors.white : AppColors.gray,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              BottomNavigationBarItem(
                label: 'Settings',
                icon: SvgPicture.asset(
                  'assets/icons/settings.svg',
                  colorFilter: ColorFilter.mode(
                    _currentIndex == 3 ? AppColors.white : AppColors.gray,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSnackBar(String message, Color? backgroundColor) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: backgroundColor,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.only(bottom: 700),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(18),
            bottomRight: Radius.circular(18),
          ),
        ),
        duration: const Duration(seconds: 3),
      ),
    );
  }
}
