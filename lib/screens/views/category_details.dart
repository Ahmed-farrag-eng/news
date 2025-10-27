import 'package:flutter/material.dart';
import 'package:news/models/articles_model.dart';
import 'package:news/models/source_model.dart';
import 'package:news/network/apis_service.dart';
import 'package:news/provider/category_provider.dart';

import 'package:news/screens/widget/artical_card_widget.dart';
import 'package:provider/provider.dart';

class CategoryDetails extends StatelessWidget {
  const CategoryDetails({super.key});

  @override
  Widget build(BuildContext context) {
    CategoryProvider provider = Provider.of<CategoryProvider>(context);

    return FutureBuilder<SourceModel?>(
      future: ApisService.getSources(provider.selectedCategory!.name),
      builder: (context, asyncSnapshot) {
        if (asyncSnapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (asyncSnapshot.hasError) {
          return Text(asyncSnapshot.error.toString());
        }
        List<Sources> sources = asyncSnapshot.data?.sources ?? [];
        // print("عدد المصادر: ${sources.length}");
        return DefaultTabController(
          length: sources.length,
          child: Column(
            children: [
              TabBar(
                padding: EdgeInsets.symmetric(horizontal: 16),
                tabAlignment: TabAlignment.start,
                isScrollable: true,
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                tabs: sources.map((e) => Tab(text: e.name ?? '')).toList(),
              ),
              Expanded(
                child: TabBarView(
                  children: sources
                      .map((e) => ArticlesList(sourceId: e.id!))
                      .toList(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class ArticlesList extends StatelessWidget {
  const ArticlesList({super.key, required this.sourceId});
  final String sourceId;
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<ArticlesModel>(
      future: ApisService.getArticles(sourceId),
      builder: (context, asyncSnapshot) {
        if (asyncSnapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (asyncSnapshot.hasError) {
          return Center(child: Text(asyncSnapshot.error.toString()));
        }
        ArticlesModel articlesModel = asyncSnapshot.data!;
        List<Articles> articles = articlesModel.articles ?? [];
        return ListView.builder(
          itemCount: articles.length,
          itemBuilder: (context, index) {
            return ArticalCardWidget(articles: articles[index]);
          },
        );
      },
    );
  }
}
