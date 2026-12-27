import 'chat_backend.dart';

/// Part 1: counts tokens and estimates what the conversation WOULD cost at paid prices.
/// (On the free tier the cost is 0 - but a product needs this number before it launches.)
class CostMeter {
  CostMeter({required this.usdPerMillionInput, required this.usdPerMillionOutput});

  /// Example prices in US dollars per 1,000,000 tokens - check the current price list.
  final double usdPerMillionInput;
  final double usdPerMillionOutput;

  int inputTokens = 0;
  int outputTokens = 0;

  /// Adds one Usage event.
  void add(Usage usage) {
   inputTokens += usage.promptTokens;
    outputTokens += usage.outputTokens;
  }

  /// inputTokens * usdPerMillionInput / 1e6 + outputTokens * usdPerMillionOutput / 1e6
  double get costUsd =>
      inputTokens * usdPerMillionInput / 1e6 +
      outputTokens * usdPerMillionOutput / 1e6;

  /// For the screen, e.g. 'in 1200 · out 300 · ≈ \$0.0011' (cost with 4 decimals).
  String summary() =>
      'in $inputTokens · out $outputTokens · ≈ \$${costUsd.toStringAsFixed(4)}';
}