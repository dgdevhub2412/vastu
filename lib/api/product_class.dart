class Item {
  final String id;
  final String name;
  final String price;
  final String note;
  final String category;
  final String image;     // maps from photoUrl
  final String photoKey;

  Item({
    required this.id,
    required this.name,
    required this.price,
    required this.note,
    required this.category,
    required this.image,
    required this.photoKey,
  });

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      id: json["_id"]?.toString() ?? "",
      name: json["name"] ?? "",
      price: json["price"]?.toString() ?? "0",
      note: json["note"] ?? "",
      category: json["category"] ?? "",
      image: json["photoUrl"] ?? "",
      photoKey: json["photoKey"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "name": name,
      "price": price,
      "note": note,
      "category": category,
      "photoUrl": image,
      "photoKey": photoKey,
    };
  }
}
