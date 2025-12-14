import 'package:flutter/material.dart';
import 'package:moviies_app/features/main_layout/favourite/favourite_tab.dart';
import 'package:moviies_app/features/main_layout/home/home_tab.dart';
import 'package:moviies_app/features/main_layout/profile/profile_tab.dart';
import 'package:moviies_app/features/main_layout/search/search_tab.dart';
import '../../core/resources/colors_manager.dart';
import '../../l10n/app_localizations.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  List<Widget> tabs = [
    HomeTab(),
    SearchTab(),
    FavouriteTab(),
    ProfileTab()
  ];
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final locale = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: ColorsManager.primaryColor,
      body: tabs[selectedIndex],
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  BottomNavigationBar _buildBottomNavBar() {
    return BottomNavigationBar(
      currentIndex: selectedIndex,
      onTap: (index) {
        setState(() {
          selectedIndex = index;
        });
      },
      type: BottomNavigationBarType.fixed,
      backgroundColor: ColorsManager.yellow,

      showSelectedLabels: false,
      showUnselectedLabels: false,

      items: [
        BottomNavigationBarItem(
          icon: Icon(
            Icons.home,
            size: selectedIndex == 0 ? 30 : 24,
            color: selectedIndex == 0
                ? ColorsManager.primaryColor
                : Colors.black,
          ),
          label: '',
        ),
        BottomNavigationBarItem(
          icon: Icon(
            Icons.search,
            size: selectedIndex == 1 ? 30 : 24,
            color: selectedIndex == 1
                ? ColorsManager.primaryColor
                : Colors.black,
          ),
          label: '',
        ),
        BottomNavigationBarItem(
          icon: Icon(
            Icons.favorite_border,
            size: selectedIndex == 2 ? 30 : 24,
            color: selectedIndex == 2
                ? ColorsManager.primaryColor
                : Colors.black,
          ),
          label: '',
        ),
        BottomNavigationBarItem(
          icon: Icon(
            Icons.person,
            size: selectedIndex == 3 ? 30 : 24,
            color: selectedIndex == 3
                ? ColorsManager.primaryColor
                : Colors.black,
          ),
          label: '',
        ),
      ],
    );
  }
}
