import 'dart:io';
import 'dart:convert';
import '../models/item.dart';

const itemsFile = 'data/items.json';

Future<List<Item>> loadItems() async {
  File file = File(itemsFile);
  if (!await file.exists()) return [];

  String contents = await file.readAsString();
  if (contents.isEmpty) return [];

  List<dynamic> data = jsonDecode(contents);
  return data.map((i) => Item.fromJson(i)).toList();
}

Future<void> saveItems(List<Item> items) async {
  File file = File(itemsFile);
  await file.writeAsString(jsonEncode(items.map((i) => i.toJson()).toList()));
}

Future<void> addItem(List<Item> items, Item item) async {
  items.add(item);
  await saveItems(items);
  print(
    "Item added: ${item.name}, Qty: ${item.quantity}, Price: \$${item.price}",
  );
}

Future<void> removeItem(List<Item> items, int id) async {
  try {
    Item item = items.firstWhere((i) => i.id == id);
    items.remove(item);
    await saveItems(items);
    print("Item removed: ${item.name}");
  } catch (e) {
    print("Item not found.");
  }
}

void listItems(List<Item> items) {
  if (items.isEmpty) {
    print("No items in inventory.");
    return;
  }

  print("\nInventory:");
  for (var item in items) {
    print(
      "${item.id}: ${item.name} - Qty: ${item.quantity} - Price: \$${item.price}",
    );
  }
}
