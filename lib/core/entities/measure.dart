class Measure {
  final double value;
  final String unit;

  Measure({required this.value, required this.unit});

  @override
  String toString() => '$value $unit';
}
