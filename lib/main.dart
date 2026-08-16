import 'package:flutter/material.dart';

void main() {
  runApp(ShopListApp());
}

class ShopListApp extends StatelessWidget {
  const ShopListApp({super.key})



  @override
  Widget build(BuildContext context) {
    return MaterialApp(
     title: 'Shop List',
      theme: ThemeData(primaryColor: Colors.red),
      home: ShopListScreen (),
    );
  }
}

class ShopListItem {
  String name;
  int quantity;
  String category;

  ShopListItem({
    required this.name,
    required this.quantity,
    required this.category,
  });
}

class ShopListScreen extends StatefulWidget {
  const ShopListScreen({super.key});
  


@override
  _ShopListState createState() => _ShopListState ();
}

class _ShopListState extends State<ShopListScreen> {
  List<ShopItem> items = [];
  bool showList = false;

void _addItem(String name, int quantity, String category) {
  setState(() {
    items.add(ShopItem(name: name, quntity: quantity, category: category))
  });
}

void _editItem(int index, String name, int quantity, String category) {
  setState(() {
    items[index] = ShopItem(name: name, quantity: quantity, category: category, index: index)
  });
}

void _deleteItem (int index) {
  setState(() {
    items.removeAt(index);
  });
  }

void _showItemDialog({int? index}) {
  final isEditing = index != null;
  final TextEditingController nameController = TextEditingController(
    text: isEditing ? items[index].name: '',
  );
  final TextEditingController quantityController = TextEditingController(
    text: isEditing ? items[index].quantity.toString(): '',
  );
  final TextEditingController categoryController = TextEditingController(
    text: isEditing ? items[index].category: '',
  );
}
}
