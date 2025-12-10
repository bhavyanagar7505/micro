import 'package:flutter/material.dart';
import 'package:microanimations/features/amount_entry/presentations/pages/amount_display_section.dart';
import 'package:microanimations/features/amount_entry/presentations/widgets/giving_option_card.dart';
import 'package:microanimations/features/amount_entry/presentations/widgets/toggle_option_card.dart';
import 'package:microanimations/features/amount_entry/presentations/widgets/amount_action_row.dart';

class AmountPage extends StatefulWidget {
  const AmountPage({super.key});

  @override
  State<AmountPage> createState() => _AmountPageState();
}

class _AmountPageState extends State<AmountPage> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  String amount = "0";
  bool keyboardVisible = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }


  void _openKeyboardAnimated() {
    setState(() => keyboardVisible = true);
    Future.delayed(const Duration(milliseconds: 10), () {
      _focusNode.requestFocus();
    });
  }


  void _onTextChanged() {
    final raw = _controller.text;

    if (raw.isEmpty) {
      setState(() => amount = "0");
      return;
    }

    if (amount == "0") {
      amount = raw.replaceFirst(RegExp(r"^0+"), "");
      if (amount.isEmpty) amount = "0";
    } else {
      amount = raw;
    }

    setState(() {
      _controller.value = TextEditingValue(
        text: amount,
        selection: TextSelection.collapsed(offset: amount.length),
      );
    });
  }

  void _addSuggestedAmount(String value) {
    final number = value.replaceAll("\$", ""); 

    setState(() {
      if (amount == "0") {
        amount = number;
      } else {
        amount += number;
      }

      _controller.value = TextEditingValue(
        text: amount,
        selection: TextSelection.collapsed(offset: amount.length),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF9F9),
      resizeToAvoidBottomInset: true,

      body: Stack(
        children: [
          Positioned(
            top: -200,
            left: 0,
            right: 0,
            child: Opacity(
              opacity: 0.01,
              child: TextField(
                controller: _controller,
                focusNode: _focusNode,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(border: InputBorder.none),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 40),
                AmountDisplaySection(
                  amount: amount,
                  onTap: _openKeyboardAnimated,
                ),
                const LegacyTile(),
                const AutoGivingTile(),
              ],
            ),
          ),

          /// ACTION ROW POSITIONED
        /// ACTION ROW POSITIONED (Perfect alignment, no cutoff)
AnimatedPositioned(
  duration: const Duration(milliseconds: 320),
  curve: Curves.easeOutCubic,
  left: 0,
  right: 0,
  bottom: keyboardVisible ? 40 : -160,

  child: AnimatedOpacity(
    duration: const Duration(milliseconds: 220),
    opacity: keyboardVisible ? 1 : 0,

    child: AnimatedSlide(
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
      offset: keyboardVisible ? Offset.zero : const Offset(0, 0.25),

      child: AmountActionRow(
        keyboardVisible: keyboardVisible,
        onActionSelected: () {},
        onSuggestionTap: _addSuggestedAmount,
      ),
    ),
  ),
)

        ],
      ),
    );
  }
}
