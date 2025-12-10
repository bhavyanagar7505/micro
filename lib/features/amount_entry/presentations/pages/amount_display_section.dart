import 'package:flutter/material.dart';

class AmountDisplaySection extends StatelessWidget {
  final String amount;
  final VoidCallback onTap;

  const AmountDisplaySection({
    super.key,
    required this.amount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 3),

        const Text(
          "How much would you like to gift?",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: 25),

        GestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.translucent,
          child: Container(
            padding: const EdgeInsets.all(8),

            child: RichText(
              text: TextSpan(
                children: [
                  WidgetSpan(
                    alignment: PlaceholderAlignment.baseline,
                    baseline: TextBaseline.alphabetic,
                    child: Transform.scale(
                      scale: 0.88,
                      child: Text(
                        "\$",
                        style: TextStyle(
                          fontSize: 80,
                          fontWeight: FontWeight.w600,
                          color: Colors.black.withOpacity(0.9),
                          height: 1.0,
                        ),
                      ),
                    ),
                  ),
                  WidgetSpan(
                    alignment: PlaceholderAlignment.baseline,
                    baseline: TextBaseline.alphabetic,
                    child: Text(
                      amount,
                      style: TextStyle(
                        fontSize: 80,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.withOpacity(0.7),
                        height: 1.0,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        const SizedBox(height: 12),
      ],
    );
  }
}
