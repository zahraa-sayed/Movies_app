import 'package:flutter/material.dart';
import '../../core/resources/assets_images.dart';
import '../../core/resources/colors_manager.dart';
import '../../core/resources/routes_manager.dart';
import '../../models/onboarding_model.dart';
import 'onboarding_control.dart';
import 'onboarding_item.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int currentIndex = 0;

  final List<OnBoardingModel> pages = [
    OnBoardingModel(
        image: ImageAssets.onBoarding1,
        title: "Find Your Next\nFavorite Movie Here",
        description: "Get access to a huge library of movies to suit all tastes. You will surely like it."),
    OnBoardingModel(
      image: ImageAssets.onBoarding2,
      title: "Discover Movies",
      description: "Explore a vast collection of movies in all qualities and genres. Find your next favorite film with ease.",
    ),
    OnBoardingModel(
      image: ImageAssets.onBoarding3,
      title: "Explore All Genres",
      description: "Discover movies from every genre, in all available qualities. Find something new and exciting to watch every day.",
    ),
    OnBoardingModel(
      image: ImageAssets.onBoarding4,
      title: "Create Watchlists",
      description: "Save movies to your watchlist to keep track of what you want to watch next. Enjoy films in various qualities and genres.",
    ),
    OnBoardingModel(
      image: ImageAssets.onBoarding5,
      title: "Rate, Review, and Learn",
      description: "Share your thoughts on the movies you've watched. Dive deep into film details and help others discover great movies with your reviews.",
    ),
    OnBoardingModel(
      image: ImageAssets.onBoarding6,
      title: "Start Watching Now",
      isLast: true,
    ),
  ];

  void nextPage() {
    if (currentIndex == pages.length - 1) {
      Navigator.pushReplacementNamed(context, RoutesManager.mainLayout);
    } else {
      _controller.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    }
  }

  void backPage() {
    _controller.previousPage(
      duration: Duration(milliseconds: 300),
      curve: Curves.ease,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.primaryColor,
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: pages.length,
              onPageChanged: (index) {
                setState(() => currentIndex = index);
              },
              itemBuilder: (_, index) => OnBoardingItem(model: pages[index]),
            ),
          ),

          OnBoardingControls(
            currentIndex: currentIndex,
            totalPages: pages.length,
            onNext: nextPage,
            onBack: backPage,
          ),
        ],
      ),
    );
  }
}