import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AmountActionRow extends StatefulWidget {
  final VoidCallback onActionSelected;
  final bool keyboardVisible;
  final Function(String) onSuggestionTap;

  const AmountActionRow({
    super.key,
    required this.onActionSelected,
    required this.keyboardVisible,
    required this.onSuggestionTap,
  });

  @override
  State<AmountActionRow> createState() => _AmountActionRowState();
}

class _AmountActionRowState extends State<AmountActionRow>
    with SingleTickerProviderStateMixin {

  int selectedIndex = 0;   // ✅ PERSONALIZE HIGHLIGHTED BY DEFAULT

  late AnimationController pop;
  late Animation<double> scale;

  @override
  void initState() {
    super.initState();

    pop = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
    );

    scale = Tween<double>(begin: 1.0, end: 1.08)
        .animate(CurvedAnimation(parent: pop, curve: Curves.easeOutBack));
  }

  @override
  void dispose() {
    pop.dispose();
    super.dispose();
  }

  void _onPillTap(int index) async {
    await pop.forward();
    await pop.reverse();
    setState(() => selectedIndex = index);
    widget.onActionSelected();
  }

  @override
  Widget build(BuildContext context) {
    const suggestionValues = ["\$5", "\$10", "\$20", "\$50", "\$100"];

    final items = [
      {"icon": Icons.circle, "label": "Personalize"},
      {"icon": Icons.card_giftcard, "label": "Last gift amount"},
      {"icon": Icons.repeat, "label": "Weekly"},
      {"icon": Icons.calendar_today, "label": "Monthly"},
      {"icon": Icons.attach_money, "label": "Special Offering"},
    ];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        /// -------- SMALL SUGGESTION CHIPS --------
        AnimatedSlide(
          duration: const Duration(milliseconds: 250),
          offset: widget.keyboardVisible ? Offset.zero : const Offset(0, 0.3),
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 250),
            opacity: widget.keyboardVisible ? 1 : 0,
            child: SizedBox(
              height: 40.h,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 14.w),
                separatorBuilder: (_, __) => SizedBox(width: 8.w),
                itemCount: suggestionValues.length,
                itemBuilder: (context, i) {
                  return GestureDetector(
                    onTap: () => widget.onSuggestionTap(suggestionValues[i]),
                    child: _suggestionChip(suggestionValues[i]),
                  );
                },
              ),
            ),
          ),
        ),

        SizedBox(height: 8.h),

        /// -------- ACTION PILLS --------
        SizedBox(
          height: 35.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 14.w),
            separatorBuilder: (_, __) => SizedBox(width: 8.w),
            itemCount: items.length,
            itemBuilder: (context, i) {
              final active = i == selectedIndex;

              return AnimatedBuilder(
                animation: pop,
                builder: (context, _) {
                  return Transform.scale(
                    scale: active ? scale.value : 1,
                    child: GestureDetector(
                      onTap: () => _onPillTap(i),
                      child: _buildPill(
                        label: items[i]["label"] as String,
                        icon: items[i]["icon"] as IconData,
                        active: active,
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  /// ---------- SMALL CHIP ----------
  Widget _suggestionChip(String value) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Text(
        value,
        style: TextStyle(
          fontSize: 13.sp,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
      ),
    );
  }

  /// ---------- MAIN PILL ----------
  Widget _buildPill({
    required String label,
    required IconData icon,
    required bool active,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: active ? const Color(0xFF43C5FF) : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(
          color: Colors.black,
          width: 2.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black,
            offset: const Offset(0, 3),
            blurRadius: 0,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 15.sp,
            color: Colors.black87,
          ),
          SizedBox(width: 6.w),
          Text(
            label,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.w700,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
