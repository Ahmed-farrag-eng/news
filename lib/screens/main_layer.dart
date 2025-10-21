import 'package:flutter/material.dart';
import 'package:news/provider/category_provider.dart';
import 'package:news/screens/views/category_details.dart';
import 'package:news/screens/views/category_view.dart';
import 'package:news/screens/views/home_drawer.dart';
import 'package:provider/provider.dart';

class MainLayer extends StatelessWidget {
  const MainLayer({super.key});
  static const String routeName = '/mainLayerScreen';

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CategoryProvider(),
      child: Consumer<CategoryProvider>(
        builder: (BuildContext context, CategoryProvider value, Widget? child) {
          return Scaffold(
            drawer: HomeDrawer(),
            appBar: AppBar(
              centerTitle: true,
              title: Text(
                value.selectedCategory != null
                    ? value.selectedCategory!.name
                    : "Home",
              ),
              actions: [IconButton(onPressed: () {}, icon: Icon(Icons.search))],
            ),
            body: value.selectedCategory != null
                ? CategoryDetails()
                : CategoryView(),
          );
        },
      ),
    );
  }
}
