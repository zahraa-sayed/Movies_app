import 'package:flutter/material.dart';

import '../../../core/resources/colors_manager.dart';

class SearchTab extends StatelessWidget {
  const SearchTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.primaryColor,
      body: Column(
        children: [
          Text("Search")
        ],
      ),
    );
  }
}
