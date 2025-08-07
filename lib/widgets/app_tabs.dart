import 'package:flutter/material.dart';

class AppTabs extends StatelessWidget {
  const AppTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return const TabBar(
      indicatorColor: Colors.red,
      labelColor: Colors.red,
      unselectedLabelColor: Colors.grey,
      tabs: [
        Tab(text: "Today's Menu"),
        Tab(text: "All Dishes"),
      ],
    );
  }
}
