class InsulinCalculatorResult {
  final double correctionDose;
  final double carbDose;
  final double totalDose;

  InsulinCalculatorResult({
    required this.correctionDose,
    required this.carbDose,
    required this.totalDose,
  });

  factory InsulinCalculatorResult.initial() =>
      InsulinCalculatorResult(correctionDose: 0, carbDose: 0, totalDose: 0);
}
