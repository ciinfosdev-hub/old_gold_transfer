import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../dashboard/widgets/dashboard_widgets.dart';


class TransferDetailsPage extends StatelessWidget {
  const TransferDetailsPage({super.key});

  Widget _field(String label, String value) => Padding(
    padding: EdgeInsets.only(bottom: 22.h),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: ts(11, color: Appcolors.grey)),
        SizedBox(height: 6.h),
        Text(value, style: ts(13, bold: true)),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.background,
      appBar: AppBar(
        backgroundColor: Appcolors.background,
        centerTitle: true,
        title: Text('Transfer Details', style: ts(18, bold: true)),
      ),
      body: ListView(
        padding: EdgeInsets.all(20.w),
        children: [
          Row(children: [
            Expanded(child: Text('GT-20261234', style: ts(18, bold: true))),
            chip('Assigned', const Color(0xFFECEAFB), const Color(0xFF5B4BD5)),
          ]),
          SizedBox(height: 18.h),
          Container(
            padding: EdgeInsets.all(14.w),
            decoration: box(),
            child:
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              _field('From Branch', 'Thrissur Main Branch'),
              _field('To Branch', 'Ernakulam Branch'),
              _field('Assigned Route',
                  'Thrissur → Puthur → Angamaly → Ernakulam'),
              _field('Total Boxes / Weight', '2 boxes · 48.750 g'),
              _field('Expected Arrival', '29 Dec 2026, 12:15 PM'),
              _field('Remarks', 'Purchased gold transfer'),
            ]),
          ),
          SizedBox(height: 18.h),
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: box(
                color: const Color(0xFFFCF1DC), border: Colors.transparent),
            child: Row(children: [
              const Icon(Icons.warning_amber, color: Appcolors.mainyellow),
              SizedBox(width: 10.w),
              Expanded(
                child: Text(
                    'Follow the BM assigned route.\nRoute changes require BM approval.',
                    style: ts(12)),
              ),
            ]),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 12.h),
          child: FilledButton(
            onPressed: () {},
            style: FilledButton.styleFrom(
              minimumSize: Size.fromHeight(50.h),
              backgroundColor: Appcolors.mainyellow,
            ),
            child: Text('Start Transfer',
                style: ts(14, bold: true, color: Colors.white)),
          ),
        ),
      ),
    );
  }
}
