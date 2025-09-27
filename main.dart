import 'dart:io';
import 'models/item.dart';
import 'services/inventory_service.dart';

void main() async {
  List<Item> items = await loadItems();

  while (true) {
    print("\n=== Inventory Management ===");
    print("1. List Items");
    print("2. Add Item");
    print("3. Remove Item");
    print("4. Exit");

    stdout.write("Choose an option: ");
    String? choice = stdin.readLineSync();

    switch (choice) {
      case "1":
        listItems(items);
        break;
      case "2":
        stdout.write("Item ID: ");
        int id = int.parse(stdin.readLineSync()!);
        stdout.write("Item Name: ");
        String name = stdin.readLineSync()!;
        stdout.write("Quantity: ");
        int qty = int.parse(stdin.readLineSync()!);
        stdout.write("Price: ");
        double price = double.parse(stdin.readLineSync()!);

        await addItem(items, Item(id, name, qty, price));
        break;
      case "3":
        stdout.write("Item ID to remove: ");
        int id = int.parse(stdin.readLineSync()!);
        await removeItem(items, id);
        break;
      case "4":
        print("Exiting...");
        exit(0);
      default:
        print("Invalid option.");
    }
  }
}
