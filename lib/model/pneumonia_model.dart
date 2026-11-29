class PredictionResult {
  final String label;
  final double confidence;
  final bool isPneumonia;

  PredictionResult({
    required this.label,
    required this.confidence,
    required this.isPneumonia,
  });
}
