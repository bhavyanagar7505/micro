import 'package:flutter/material.dart';
import 'package:microanimations/features/amount_entry/presentations/widgets/custom_toggle_switch.dart';

class AutoGivingTile extends StatefulWidget {
  const AutoGivingTile({super.key});

  @override
  State<AutoGivingTile> createState() => _AutoGivingTileState();
}

class _AutoGivingTileState extends State<AutoGivingTile> {
  bool isOn = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(35),
        border: Border.all(
          color: const Color(0xFFE1DFDF),
          width: 1.2,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Enable AutoGiving",
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Make the habit of giving effortless",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),
          ExactToggleSwitch(
            value: isOn,
            onTap: () => setState(() => isOn = !isOn),
          ),
        ],
      ),
    );
  }
}
