class Money {
  final int amount;
  final String currency;

  Money({required this.amount, required this.currency});

  @override
  String toString() {
    final value = amount / 100;

    if (value == value.toInt()) {
      return '${value.toInt()}$currency';
    } else {
      return '${value.toStringAsFixed(2)}$currency';
    }
  }
}
