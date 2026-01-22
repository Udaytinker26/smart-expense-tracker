class CategoryAI {
  static String detectCategory(String title) {
    final text = title.toLowerCase();

    if (_food.any((k) => text.contains(k))) return "Food";
    if (_travel.any((k) => text.contains(k))) return "Travel";
    if (_shopping.any((k) => text.contains(k))) return "Shopping";
    if (_entertainment.any((k) => text.contains(k))) return "Entertainment";
    if (_bills.any((k) => text.contains(k))) return "Bills";

    return "Others";
  }

  static const List<String> _food = [
    "pizza",
    "burger",
    "food",
    "restaurant",
    "swiggy",
    "zomato",
    "tea",
    "coffee"
  ];

  static const List<String> _travel = [
    "uber",
    "ola",
    "bus",
    "train",
    "flight",
    "fuel",
    "petrol",
    "diesel"
  ];

  static const List<String> _shopping = [
    "amazon",
    "flipkart",
    "mall",
    "shopping",
    "clothes",
    "shirt",
    "shoes"
  ];

  static const List<String> _entertainment = [
    "netflix",
    "prime",
    "movie",
    "cinema",
    "spotify",
    "music"
  ];

  static const List<String> _bills = [
    "electricity",
    "water",
    "gas",
    "recharge",
    "internet",
    "wifi"
  ];
}
