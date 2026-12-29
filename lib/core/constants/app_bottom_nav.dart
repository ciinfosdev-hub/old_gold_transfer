import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app_colors.dart';

class AppBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const tabs = [
    (Icons.home_outlined, 'Home'),
    (Icons.swap_horiz, 'Transfer'),
    (Icons.location_on_outlined, 'Tracking'),
    (Icons.person_outline, 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        margin: EdgeInsets.fromLTRB(16.w, 0, 16.w, 8.h),
        padding: EdgeInsets.symmetric(vertical: 10.h),
        decoration: BoxDecoration(
          color: Appcolors.secondary,
          borderRadius: BorderRadius.circular(40.r),
        ),
        child: Row(
          children: [
            for (var i = 0; i < tabs.length; i++) Expanded(child: _item(i)),
          ],
        ),
      ),
    );
  }

  Widget _item(int i) {
    final color = i == currentIndex ? Appcolors.darkyellow : Colors.white;

    return InkResponse(
      onTap: () => onTap(i),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(tabs[i].$1, color: color),
          Text(tabs[i].$2, style: TextStyle(fontSize: 10.sp, color: color)),
        ],
      ),
    );
  }
}
