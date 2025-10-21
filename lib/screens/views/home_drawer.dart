import 'package:flutter/material.dart';
import 'package:news/common/extensions/theme_extension.dart';
import 'package:news/provider/category_provider.dart';
import 'package:provider/provider.dart';

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 270,
      backgroundColor: Colors.black,
      child: Column(
        children: [
          Container(
            height: 166,
            width: 270,
            decoration: BoxDecoration(color: Colors.white),
            alignment: Alignment.center,
            child: Text("News App", style: context.getTextTheme.displayMedium),
          ),
          ListTile(
            onTap: () {
              Provider.of<CategoryProvider>(
                context,
                listen: false,
              ).emptyCategory();
              Navigator.of(context).pop();
            },
            leading: Icon(Icons.home_filled, color: Colors.white),
            title: Text(
              "Go Home",
              style: context.getTextTheme.displaySmall!.copyWith(
                color: Colors.white,
              ),
            ),
          ),
          Divider(endIndent: 16, indent: 16),
        ],
      ),
    );
  }
}
