import 'package:flutter/material.dart';

class PriceText extends StatelessWidget {
  final int price;
  final TextStyle? style;

  const PriceText({super.key, required this.price, this.style});

  String _formatCurrency(int value) {
    // Manual formatting for "Rp 1.500.000" without intl dependency
    String priceStr = value.toString();
    String result = "";
    int count = 0;

    for (int i = priceStr.length - 1; i >= 0; i--) {
      result = priceStr[i] + result;
      count++;
      if (count == 3 && i > 0) {
        result = ".$result";
        count = 0;
      }
    }

    return "Rp $result";
  }

  @override
  Widget build(BuildContext context) {
    return Text(_formatCurrency(price), style: style);
  }
}