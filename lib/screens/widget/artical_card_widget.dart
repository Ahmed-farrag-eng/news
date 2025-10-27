import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news/common/extensions/theme_extension.dart';
import 'package:news/models/articles_model.dart';
import 'package:timeago/timeago.dart' as timeago;

class ArticalCardWidget extends StatelessWidget {
  const ArticalCardWidget({super.key, required this.articles});
  final Articles articles;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: context.getTheme.scaffoldBackgroundColor,
        border: Border.all(color: context.getTheme.colorScheme.primary),
      ),
      child: Column(
        spacing: 10,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(16),
            child: CachedNetworkImage(
              imageUrl: articles.urlToImage ?? '',
              width: double.infinity,
              height: 220,
              fit: BoxFit.cover,
              // alignment: Alignment.center,
              placeholder: (context, url) =>
                  Center(child: CircularProgressIndicator()),
              errorWidget: (context, url, error) => Icon(Icons.broken_image),
            ),
          ),
          Text(
            articles.title ?? '',
            style: context.getTextTheme.displayLarge!.copyWith(fontSize: 16),
          ),
          Row(
            spacing: 20,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  articles.author ?? '',
                  style: TextStyle(
                    color: Color(0xffa0a0a0),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Text(
                timeago.format(DateTime.parse(articles.publishedAt ?? '')),
                style: TextStyle(
                  color: Color(0xffa0a0a0),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
