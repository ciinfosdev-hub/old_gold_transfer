import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../dashboard/widgets/dashboard_widgets.dart';

import '../../viewmodel/transfer_view_model.dart';
import '../../widgets/transfer_widgets.dart';

class RequestReroutePage extends StatefulWidget {
  const RequestReroutePage({super.key});

  @override
  State<RequestReroutePage> createState() => _RequestReroutePageState();
}

class _RequestReroutePageState extends State<RequestReroutePage> {
  String _reason = 'Road Work / Block';
  final _remarks = TextEditingController();

  @override
  void dispose() {
    _remarks.dispose();
    super.dispose();
  }

  InputDecoration get _field {
    final border = OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: const BorderSide(color: kLine));
    return InputDecoration(
        filled: true, fillColor: Colors.white, enabledBorder: border, focusedBorder: border);
  }

  @override
  Widget build(BuildContext context) {
    final vm = TransferViewModel.instance;
    final t = vm.mine;
    return Scaffold(
      backgroundColor: Appcolors.background,
      appBar: transferAppBar('Request Route Change'),
      body: ListView(padding: EdgeInsets.all(20.w), children: [
        panel(
          child: Row(children: [
            const Icon(Icons.apartment, color: kGold),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(t.id, style: ts(13, bold: true)),
                Text('Thrissur → ${t.to}', style: ts(11)),
              ]),
            ),
            Text('Transit', style: ts(11, bold: true, color: kBlue)),
          ]),
        ),
        SizedBox(height: 16.h),
        Text('Current Location\nKoratty Road, Chalakudy', style: ts(12, bold: true)),
        SizedBox(height: 16.h),
        Text('Reason for Route Change *', style: ts(11, color: Appcolors.grey)),
        SizedBox(height: 6.h),
        DropdownButtonFormField<String>(
          initialValue: _reason,
          decoration: _field,
          items: [
            for (final r in ['Road Work / Block', 'Road Closed', 'Accident / Traffic'])
              DropdownMenuItem(value: r, child: Text(r, style: ts(13))),
          ],
          onChanged: (v) => _reason = v!,
        ),
        SizedBox(height: 16.h),
        Text('Remarks *', style: ts(11, color: Appcolors.grey)),
        SizedBox(height: 6.h),
        TextField(
          controller: _remarks,
          maxLines: 3,
          onChanged: (_) => setState(() {}),
          decoration: _field.copyWith(hintText: 'What is blocking the route?'),
        ),
        SizedBox(height: 16.h),
        panel(
          color: const Color(0xFFFCF1DC),
          border: Colors.transparent,
          child: Row(children: [
            const Icon(Icons.warning_amber_rounded, color: kGold),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                  'Sent to the Branch Manager. Current route stays active until approval.',
                  style: ts(11)),
            ),
          ]),
        ),
      ]),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: FilledButton(
            onPressed: _remarks.text.trim().isEmpty
                ? null
                : () {
              vm.requestReroute('$_reason. ${_remarks.text.trim()}');
              Navigator.pop(context);
            },
            style: FilledButton.styleFrom(
                backgroundColor: kGold, minimumSize: Size.fromHeight(50.h)),
            child: const Text('Submit Request'),
          ),
        ),
      ),
    );
  }
}