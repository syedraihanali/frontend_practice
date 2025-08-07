import 'package:flutter/material.dart';
import 'package:frontend_practice/data/info.dart';
import 'package:frontend_practice/widgets/all_dish.dart';
import 'package:frontend_practice/widgets/app_tabs.dart';
import 'package:frontend_practice/widgets/heading.dart';
import 'package:frontend_practice/widgets/todays_menu.dart';


class HomeScreen extends StatelessWidget {
 const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          leading: Icon(Icons.arrow_back, color: Colors.black, size: 30),
          title: Center(
            child: Text(
              basicInfoList.name,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          actions: [Icon(Icons.more_vert, size: 30, color: Colors.black)],
        ),
        body: ListView(
          children: [
            Heading(info: basicInfoList),
            const AppTabs(),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.5,
              child: TabBarView(children: [TodaysMenu(), AllDishesList()]),
            ),
          ],
        ),
      ),
    );
  }
}
