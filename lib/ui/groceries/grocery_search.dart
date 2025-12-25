import 'package:flutter/material.dart';

class GrocerySearch extends StatelessWidget {
  const GrocerySearch({super.key, required this.groceryId});

  final String groceryId;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.green[400],
      child: Center(
        child: Text("Feeds for classroom $groceryId")
      ),
    );
  }
}
