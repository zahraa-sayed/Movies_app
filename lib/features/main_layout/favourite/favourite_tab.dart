import 'package:flutter/material.dart';

import '../../../core/resources/colors_manager.dart';

class FavouriteTab extends StatelessWidget {
  const FavouriteTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.primaryColor,
      body: Column(
        children: [
          Text("Favourite")
        ],
      ),
    );
  }
}
