import 'package:flutter/material.dart';
import '../../../core/constants/app_bottom_nav.dart';
import '../../../core/constants/app_colors.dart';
import '../../transfer/views/staff/bm_trip_view.dart';
import '../../transfer/views/staff/staff_trip_view.dart';
import '../../transfer/views/staff/transfer_list_view.dart';
import '../views/bm_dashboard.dart';

class MainShell extends StatefulWidget {
  final bool isBm;
  const MainShell({super.key, required this.isBm});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  void _go(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Appcolors.background,
    body: SafeArea(
      child: switch (_index) {
        0 => BmDashboard(),
        1 => TransferListView(isBm: widget.isBm, onOpen: () => _go(2)),
        2 => widget.isBm ? const BmTrackingView() : const StaffTripView(),
        _ => const Center(child: Text('Profile coming soon')),
      },
    ),
    bottomNavigationBar: AppBottomNav(currentIndex: _index, onTap: _go),
  );
}






// import 'package:flutter/material.dart';
//
// import '../../../core/constants/app_bottom_nav.dart';
// import '../../../core/constants/app_colors.dart';
//
// import '../../transfer/views/staff/bm_trip_view.dart';
// import '../../transfer/views/staff/staff_trip_view.dart';
// import '../../transfer/views/staff/transfer_list_view.dart';
// import '../views/bm_dashboard.dart';

// import '../views/staff_dashboard.dart';
//
// class MainShell extends StatefulWidget {
//   final bool isBm;
//   const MainShell({super.key, required this.isBm});
//
//   @override
//   State<MainShell> createState() => _MainShellState();
// }
//
// class _MainShellState extends State<MainShell> {
//   int _index = 0;
//
//   void _go(int i) => setState(() => _index = i);
//
//   @override
//   Widget build(BuildContext context) => Scaffold(
//     backgroundColor: Appcolors.background,
//     body: SafeArea(
//       child: switch (_index) {
//         0 => widget.isBm
//             ? BmDashboard(
//
//         )   // no const here
//             : StaffDashboard(onOpenTrip: ()=> _go(2),),
//         1 => TransferListView(isBm: widget.isBm, onOpen: () => _go(2)),
//         2 => widget.isBm ? const BmTrackingView() : const StaffTripView(),
//         _ => const Center(child: Text('Profile coming soon')),
//       },
//     ),
//     bottomNavigationBar: AppBottomNav(currentIndex: _index, onTap: _go),
//   );
// }