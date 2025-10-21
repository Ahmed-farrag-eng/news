import 'package:flutter/material.dart';
import 'package:news/common/extensions/theme_extension.dart';

class NewsCardWidget extends StatelessWidget {
  const NewsCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      margin: EdgeInsets.symmetric(vertical: 8),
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
            child: Image.network(
              "https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/396e9/MainBefore.jpg",
              width: double.infinity,
              height: 220,
              fit: BoxFit.cover,
            ),
          ),
          Text(
            "40-year-old man falls 200 feet to his death while canyoneering at national park",
            style: context.getTextTheme.displayLarge!.copyWith(fontSize: 16),
          ),
          Row(
            spacing: 20,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  "By : DANIEL NIEMANN Associated Press, MIKE CORDER Associated Press",
                  style: TextStyle(
                    color: Color(0xffa0a0a0),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Text(
                "15 minutes ago",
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
