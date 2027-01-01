import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/app_colors.dart';

import '../../transfer/data/transfer.dart';
import '../../transfer/viewmodel/transfer_view_model.dart';
import '../../transfer/views/bm/reroute_request_page.dart';
import '../widgets/dashboard_widgets.dart';


class BmDashboard extends StatelessWidget {
  const BmDashboard({super.key});

  Widget _count(String n, String label, IconData icon, Color color,
      [VoidCallback? onTap]) => Expanded(
    child: GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(12.w),
        decoration: box(),
        child: Row(children: [
          CircleAvatar(
            radius: 20.r,
            backgroundColor: color.withValues(alpha: 0.12),
            child: Icon(icon, color: color, size: 20.sp),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(n, style: ts(18, bold: true)),
                  Text(label, style: ts(10, color: Appcolors.grey)),
                ]),
          ),
        ]),
      ),
    ),
  );

  Widget _transfer(
      String id, String route, String info, String status, Color color) =>
      Container(
        margin: EdgeInsets.only(top: 8.h),
        padding: EdgeInsets.all(12.w),
        decoration: box(),
        child: Row(children: [
          const Icon(Icons.business, color: Appcolors.mainyellow),
          SizedBox(width: 12.w),
          Expanded(
            child:
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Expanded(child: Text(id, style: ts(13, bold: true))),
                chip(status, color.withValues(alpha: 0.12), color),
              ]),
              Text(route, style: ts(12)),
              Text(info, style: ts(11, color: Appcolors.grey)),
            ]),
          ),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF5B4BD5);
    const green = Color(0xFF1E7D45);
    const dark = Appcolors.secondary;
    return ListView(
      padding: EdgeInsets.all(20.w),
      children: [
        Row(children: [
          CircleAvatar(
              radius: 17.r,
              backgroundColor: Appcolors.mainyellow,
              child: const Icon(Icons.layers, color: Colors.white, size: 18)),
          SizedBox(width: 8.w),
          Expanded(child: Text('Old Gold Transfer', style: ts(16, bold: true))),
          const Badge(child: Icon(Icons.notifications_none)),
          SizedBox(width: 14.w),
          CircleAvatar(
              radius: 18.r,
              backgroundColor: dark,
              child: const Icon(Icons.person_outline, color: Colors.white)),
        ]),
        SizedBox(height: 14.h),
        Text('Welcome back,', style: ts(12, color: Appcolors.grey)),
        Text('Branch Manager', style: ts(21, bold: true)),
        Text('Thrissur Main Branch ⌄', style: ts(13)),
        SizedBox(height: 10.h),
        Row(children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search transfer, box, or request',
                hintStyle: ts(12, color: Appcolors.grey),
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                isDense: true,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.r)),
              ),
            ),
          ),
          SizedBox(width: 8.w),
          IconButton.filled(
            onPressed: () {},
            style: IconButton.styleFrom(backgroundColor: dark),
            icon: const Icon(Icons.qr_code_scanner, color: Colors.white),
          ),
        ]),
        SizedBox(height: 12.h),
        Container(
          padding: EdgeInsets.all(20.w),
          decoration:
          box(color: const Color(0xFF80601B), border: Colors.transparent),
          child: Row(children: [
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Gold Transfer',
                        style: ts(20, bold: true, color: Colors.white)),
                    Text('Branch to Branch / Regional Office',
                        style: ts(11, color: Colors.white)),
                  ]),
            ),
            Icon(Icons.layers_outlined,
                size: 48.sp, color: Appcolors.darkyellow),
          ]),
        ),
        SizedBox(height: 10.h),
        Row(children: [
          _count('3', 'In Transit', Icons.swap_horiz, blue),
          SizedBox(width: 8.w),
          _count('12', 'Completed', Icons.check, green),
        ]),
        SizedBox(height: 8.h),
        Row(children: [
          _count('2', 'Awaiting Pickup', Icons.schedule, Appcolors.mainyellow),
          SizedBox(width: 8.w),
          Expanded(child: ListenableBuilder(
            listenable: TransferViewModel.instance,
            builder: (_, __) {
              final pending = TransferViewModel.instance.trips
                  .where((t) => t.reroute == Reroute.pending)
                  .length;
              return Row(children: [
                _count('$pending', 'Route Alert', Icons.warning_amber, Colors.red,
                        () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const RerouteRequestsPage()))),
              ]);
            },
          )),
        ]),
        SizedBox(height: 16.h),
        Row(children: [
          Expanded(
              child: Text("Today's Transfers", style: ts(15, bold: true))),
          Text('View All ›', style: ts(12)),
        ]),
        _transfer('GT-20261234', 'Thrissur Branch → Ernakulam Branch',
            '48.750 g | 2 Boxes', 'In Transit', blue),
        _transfer('GT-20261233', 'Thrissur Branch → Regional Office',
            '102.480 g | 5 Boxes', 'Completed', green),
      ],
    );
  }
}