import 'package:flutter/material.dart';

import '../../../core/constants/app_bottom_nav.dart';
import '../../../core/constants/app_colors.dart';
import '../views/bm_dashboard.dart';
import '../views/staff_dashboard.dart';


class MainShell extends StatefulWidget {
  final bool isBm;
  const MainShell({super.key, required this.isBm});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.background,
      body: SafeArea(
        child: _index == 0
            ? (widget.isBm ? const BmDashboard() : const StaffDashboard())
            : Center(
          child: Text('${AppBottomNav.tabs[_index].$2} coming soon'),
        ),
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
      ),
    );
  }
}
