import 'package:flutter/material.dart';
import 'package:news/common/extensions/theme_extension.dart';
import 'package:news/enums/category_enum.dart';
import 'package:news/provider/category_provider.dart';
import 'package:provider/provider.dart';

class CategoryCardWidget extends StatelessWidget {
  const CategoryCardWidget({
    super.key,
    required this.categoryEnum,
    required this.isRight,
  });
  final CategoryEnum categoryEnum;
  final bool isRight;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Provider.of<CategoryProvider>(
          context,
          listen: false,
        ).selectCategory(categoryEnum);
      },
      child: Container(
        padding: EdgeInsets.all(16),
        margin: EdgeInsets.symmetric(vertical: 8),
        alignment: isRight ? Alignment.centerRight : Alignment.centerLeft,
        height: 198,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: context.getTheme.colorScheme.primary,
          image: DecorationImage(
            image: AssetImage(categoryEnum.getImagePath()),
            fit: BoxFit.fitWidth,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Text(
                categoryEnum.name,
                style: context.getTextTheme.displayLarge!.copyWith(
                  color: context.getTheme.colorScheme.secondary,
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(84),
                color: Color(0x77ffffff),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: isRight
                    ? [
                        Padding(
                          padding: const EdgeInsets.only(
                            top: 9,
                            bottom: 9,
                            left: 16,
                            right: 10,
                          ),
                          child: Text(
                            "View All",
                            style: context.getTextTheme.titleMedium,
                          ),
                        ),
                        Container(
                          height: 54,
                          width: 54,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: context.getTheme.scaffoldBackgroundColor,
                          ),
                          child: IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.arrow_forward_ios_rounded),
                          ),
                        ),
                      ]
                    : [
                        Container(
                          height: 54,
                          width: 54,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: context.getTheme.scaffoldBackgroundColor,
                          ),
                          child: IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.arrow_back_ios_rounded),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                            top: 9,
                            bottom: 9,
                            left: 10,
                            right: 16,
                          ),
                          child: Text(
                            "View All",
                            style: context.getTextTheme.titleMedium,
                          ),
                        ),
                      ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
