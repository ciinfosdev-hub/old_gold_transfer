import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/app_colors.dart';
import '../../dashboard/widgets/dashboard_widgets.dart';

const kGold = Color(0xFFC99A28);
const kBlue = Color(0xFF5145D6);
const kRed = Color(0xFFD93A34);
const kGreen = Color(0xFF1E7D45);
const kInk = Color(0xFF222222);
const kLine = Color(0xFFE8E4DA);

PreferredSizeWidget transferAppBar(String title, {List<Widget>? actions}) => AppBar(
  backgroundColor: Appcolors.background,
  centerTitle: true,
  title: Text(title, style: ts(17, bold: true)),
  actions: actions,
);

Widget panel({required Widget child, Color color = Colors.white, Color border = kLine}) =>
    Container(
      width: double.infinity,
      padding: EdgeInsets.all(14.w),
      decoration: box(color: color, border: border),
      child: child,
    );

class TransferHeader extends StatelessWidget {
  const TransferHeader({
    super.key,
    this.status = 'In Transit',
    this.color = kBlue,
    this.showRoute = true,
  });

  final String status;
  final Color color;
  final bool showRoute;

  @override
  Widget build(BuildContext context) => Row(children: [
    Expanded(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('GT-20261234', style: ts(18, bold: true)),
        if (showRoute)
          Text('Thrissur Branch → Ernakulam Branch', style: ts(11)),
      ]),
    ),
    Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(status, style: ts(11, bold: true, color: color)),
    ),
  ]);
}

class TransferButton extends StatelessWidget {
  const TransferButton(this.label, {super.key, required this.onTap, this.color = kGold});

  final String label;
  final VoidCallback onTap;
  final Color color;

  @override
  Widget build(BuildContext context) => FilledButton(
    onPressed: onTap,
    style: FilledButton.styleFrom(
      minimumSize: Size.fromHeight(50.h),
      backgroundColor: color,
      foregroundColor: color == Colors.white ? kInk : Colors.white,
      side: color == Colors.white ? const BorderSide(color: kLine) : null,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
    ),
    child: Text(label),
  );
}
