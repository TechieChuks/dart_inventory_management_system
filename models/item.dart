class Item {
  int id;
  String name;
  int quantity;
  double price;

  Item(this.id, this.name, this.quantity, this.price);

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'quantity': quantity,
    'price': price,
  };

  factory Item.fromJson(Map<String, dynamic> json) =>
      Item(json['id'], json['name'], json['quantity'], json['price']);
}
