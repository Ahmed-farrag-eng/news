import 'package:flutter/material.dart';

import 'package:news/screens/widget/news_card_widget.dart';

class CategoryDetails extends StatelessWidget {
  const CategoryDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          TabBar(
            padding: EdgeInsets.symmetric(horizontal: 16),
            tabAlignment: TabAlignment.start,
            isScrollable: true,
            indicatorSize: TabBarIndicatorSize.tab,
            dividerColor: Colors.transparent,
            tabs: [
              Tab(text: "data"),
              Tab(text: "data"),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                ListView.builder(
                  padding: EdgeInsets.all(16),
                  itemCount: 5,
                  itemBuilder: (context, index) {
                    return NewsCardWidget();
                  },
                ),
                ListView.builder(
                  padding: EdgeInsets.all(16),
                  itemCount: 5,
                  itemBuilder: (context, index) {
                    return NewsCardWidget();
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
