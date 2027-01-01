import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/app_colors.dart';


import '../../transfer/data/transfer.dart';
import '../../transfer/viewmodel/transfer_view_model.dart';
import '../../transfer/views/staff/scan_box_page.dart';
import '../../transfer/views/staff/transfer_details_page.dart';
import '../widgets/dashboard_widgets.dart';

class StaffDashboard extends StatelessWidget {
  const StaffDashboard({super.key, required this.onOpenTrip});

  /// Opens the Tracking tab.
  final VoidCallback onOpenTrip;

  Widget _stat(String value, String label) => Expanded(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [Text(value, style: ts(13)), Text(label, style: ts(13))],
    ),
  );

  void _open(BuildContext context, Widget page) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => page));

  void _startTransfer() {
    final vm = TransferViewModel.instance;
    if (vm.mine.stage == Stage.ready) vm.moveTo(Stage.inTransit);
    onOpenTrip();
  }

  Future<void> _scan(BuildContext context) async {
    final boxes = await Navigator.push<List<ScannedBox>>(
        context, MaterialPageRoute(builder: (_) => const ScanBoxPage()));
    final vm = TransferViewModel.instance;
    if (boxes == null || boxes.isEmpty || vm.mine.stage != Stage.assigned) return;
    vm.boxesScanned(boxes.length,
        boxes.fold(0.0, (sum, b) => sum + double.parse(b.weight)));
  }

  Widget _button(String text, Color bg, Color fg, [VoidCallback? onTap]) =>
      SizedBox(
        height: 50.h,
        width: double.infinity,
        child: FilledButton(
          onPressed: onTap ?? () {},
          style: FilledButton.styleFrom(
            backgroundColor: bg,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14.r)),
          ),
          child: Text(text, style: ts(14, bold: true, color: fg)),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(20.w),
      children: [
        Row(children: [
          Expanded(child: Text('Old Gold Transfer', style: ts(16, bold: true))),
          const Icon(Icons.notifications_none),
        ]),
        SizedBox(height: 16.h),
        Row(children: [
          CircleAvatar(radius: 30.r, backgroundColor: const Color(0xFFFCF1DC)),
          SizedBox(width: 14.w),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Welcome,', style: ts(12, color: Appcolors.grey)),
            Text('Akhil Dev', style: ts(20, bold: true)),
            Text('EMP0017', style: ts(12, color: Appcolors.grey)),
          ]),
        ]),
        SizedBox(height: 18.h),
        Container(
          padding: EdgeInsets.all(14.w),
          decoration: box(
              color: const Color(0xFFFCF1DC), border: Appcolors.mainyellow),
          child:
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(
                  child: Text('Assigned Transfer\nGT-20261234',
                      style: ts(14, bold: true))),
              ListenableBuilder(
                listenable: TransferViewModel.instance,
                builder: (_, __) => chip(
                    TransferViewModel.instance.mine.stage.label,
                    Appcolors.mainyellow,
                    Colors.white),
              ),
            ]),
            SizedBox(height: 16.h),
            Text('Thrissur → Ernakulam', style: ts(13)),
            SizedBox(height: 22.h),
            Row(children: [
              _stat('48.750 g', 'Total Weight'),
              _stat('2', 'Total Boxes'),
            ]),
          ]),
        ),
        SizedBox(height: 22.h),
        Text('BM Route', style: ts(14, bold: true)),
        SizedBox(height: 8.h),
        Text('Thrissur → Puthur → Angamaly → Ernakulam', style: ts(12)),
        SizedBox(height: 6.h),
        Text('Distance: 86.4 km | Est. Time: 1 hr 52 min',
            style: ts(11, color: Appcolors.grey)),
        SizedBox(height: 18.h),
        _button('Start Transfer', Appcolors.mainyellow, Colors.white,
            _startTransfer),
        SizedBox(height: 12.h),
        Row(children: [
          Expanded(
              child: _button('View Details', Colors.white, Appcolors.bodytext,
                      () => _open(context, const TransferDetailsPage()))),
          SizedBox(width: 12.w),
          Expanded(
              child: _button('Scan Box QR', Colors.white, Appcolors.bodytext,
                      () => _scan(context))),
        ]),
      ],
    );
  }
}