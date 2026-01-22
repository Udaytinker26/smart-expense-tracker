import '../models/expense_model.dart';

class InsightsAI {
  static Map<String, dynamic> generateMonthlyInsights(
      List<Expense> expenses) {
    if (expenses.isEmpty) {
      return {
        "total": 0.0,
        "topCategory": "None",
        "tip": "Start adding expenses to see insights."
      };
    }

    double total = 0;
    final Map<String, double> categoryTotals = {};

    for (var e in expenses) {
      total += e.amount;
      categoryTotals[e.category] =
          (categoryTotals[e.category] ?? 0) + e.amount;
    }

    // Find top category
    String topCategory = categoryTotals.keys.first;
    double maxAmount = categoryTotals[topCategory]!;

    categoryTotals.forEach((cat, amt) {
      if (amt > maxAmount) {
        topCategory = cat;
        maxAmount = amt;
      }
    });

    String tip = _generateTip(topCategory, maxAmount, total);

    return {
      "total": total,
      "topCategory": topCategory,
      "tip": tip,
    };
  }

  static String _generateTip(
      String category, double categoryAmount, double total) {
    final percent = (categoryAmount / total) * 100;

    if (percent > 40 && category == "Food") {
      return "🍔 Food expenses are high. Try cooking at home to save money.";
    }

    if (percent > 35 && category == "Shopping") {
      return "🛍️ Shopping dominates your spending. Plan purchases wisely.";
    }

    if (percent > 30 && category == "Entertainment") {
      return "🎬 Entertainment spending is high. Consider budget limits.";
    }

    if (percent > 30 && category == "Travel") {
      return "🚕 Travel costs are high. Look for cost-effective options.";
    }

    return "👍 Your spending looks balanced. Keep it up!";
  }
}
