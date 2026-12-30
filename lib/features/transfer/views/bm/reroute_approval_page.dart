import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../dashboard/widgets/dashboard_widgets.dart';
import '../../widgets/transfer_widgets.dart';

class RerouteApprovedPage extends StatelessWidget {
  const RerouteApprovedPage({super.key, required this.transferId});

  final String transferId;

  Widget _row(String label, String value) => Padding(
    padding: EdgeInsets.symmetric(vertical: 8.h),
    child: Row(children: [
      Expanded(flex: 2, child: Text(label, style: ts(11, color: Appcolors.grey))),
      Expanded(flex: 3, child: Text(value, style: ts(12, bold: true))),
    ]),
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Appcolors.background,
    body: SafeArea(
      child: ListView(padding: EdgeInsets.all(20.w), children: [
        SizedBox(height: 40.h),
        CircleAvatar(
          radius: 40.r,
          backgroundColor: kGreen,
          child: Icon(Icons.check, color: Colors.white, size: 34.r),
        ),
        SizedBox(height: 20.h),
        Text('Route Change Approved',
            textAlign: TextAlign.center, style: ts(20, bold: true)),
        SizedBox(height: 8.h),
        Text('The route is updated and the employee is notified.',
            textAlign: TextAlign.center, style: ts(11, color: Appcolors.grey)),
        SizedBox(height: 20.h),
        panel(
          child: Column(children: [
            _row('Transfer ID', transferId),
            _row('Approved Route', 'Via Chalakudy, Aluva'),
            _row('Approved By', 'Branch Manager'),
            _row('Approved On', '29 Dec, 10:42 AM'),
          ]),
        ),
      ]),
    ),
    bottomNavigationBar: SafeArea(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: TransferButton('View Live Tracking',
            onTap: () => Navigator.pop(context)),
      ),
    ),
  );
}