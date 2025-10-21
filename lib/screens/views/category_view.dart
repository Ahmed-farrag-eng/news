import 'package:flutter/material.dart';
import 'package:news/common/extensions/theme_extension.dart';
import 'package:news/enums/category_enum.dart';
import 'package:news/screens/widget/category_card_widget.dart';

class CategoryView extends StatelessWidget {
  const CategoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Good Morning\nHere is Some News For You",
              style: context.getTextTheme.titleMedium,
            ),

            ...List.generate(
              CategoryEnum.values.length,
              (index) => CategoryCardWidget(
                categoryEnum: CategoryEnum.values[index],
                isRight: (index % 2 != 0),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
