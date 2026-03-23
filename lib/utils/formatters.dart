String formatCurrency(double amount) {
  // Basic IN₹ formatting; you can replace with intl.NumberFormat later
  return '₹' + amount.toStringAsFixed(2);
}

