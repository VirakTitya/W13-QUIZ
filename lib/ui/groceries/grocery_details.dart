import 'package:flutter/material.dart';
import 'grocery_list.dart';

import 'grocery_search.dart';

class GroceryDetails extends StatefulWidget {
  const GroceryDetails({super.key, required this.groceryId});

  final String groceryId;

  @override
  State<GroceryDetails> createState() => _GroceryDetailsState();
}

enum GroceryTab {groceryTab, searchTab} 

class _GroceryDetailsState extends State<GroceryDetails> {

  GroceryTab _currentTab = GroceryTab.groceryTab;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Grocery ${widget.groceryId}')),
      body: IndexedStack(
        index: _currentTab.index,
        children: [
          GroceryList(groceryId: widget.groceryId),
          GrocerySearch(groceryId: widget.groceryId)
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentTab.index,
        selectedItemColor: Colors.red,
        onTap: (index) {
          setState(() {
            _currentTab = GroceryTab.values[index];
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dynamic_feed),
            label: 'Groceries',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.people), 
            label: 'Search'
          ),
        ],
      ),
    );
  }
}
