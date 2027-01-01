import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../dashboard/widgets/dashboard_widgets.dart';

import '../../data/transfer.dart';
import '../../viewmodel/transfer_view_model.dart';
import '../../widgets/transfer_widgets.dart';

class DeliveryConfirmationPage extends StatefulWidget {
  const DeliveryConfirmationPage({super.key});

  @override
  State<DeliveryConfirmationPage> createState() => _DeliveryConfirmationPageState();
}

class _DeliveryConfirmationPageState extends State<DeliveryConfirmationPage> {
  static const _checks = ['Box QR / barcode verified', 'Seals intact', 'Weight matches'];
  final _done = <String>{};
  final _receiver = TextEditingController();

  @override
  void dispose() {
    _receiver.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = TransferViewModel.instance;
    final t = vm.mine;
    final ready = _done.length == _checks.length && _receiver.text.trim().isNotEmpty;
    return Scaffold(
      backgroundColor: Appcolors.background,
      appBar: transferAppBar('Confirm delivery'),
      body: ListView(padding: EdgeInsets.all(20.w), children: [
        Text('${t.id} · ${t.to}', style: ts(16, bold: true)),
        Text('${t.boxes} boxes · ${t.grams.toStringAsFixed(3)} g', style: ts(13)),
        SizedBox(height: 14.h),
        for (final c in _checks)
          CheckboxListTile(
            value: _done.contains(c),
            title: Text(c, style: ts(13)),
            onChanged: (v) => setState(() => v! ? _done.add(c) : _done.remove(c)),
          ),
        SizedBox(height: 10.h),
        TextField(
          controller: _receiver,
          onChanged: (_) => setState(() {}),
          decoration: const InputDecoration(
              labelText: 'Received by', border: OutlineInputBorder()),
        ),
      ]),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: FilledButton(
            onPressed: ready
                ? () {
              vm.moveTo(Stage.delivered);
              Navigator.pop(context);
            }
                : null,
            style: FilledButton.styleFrom(
                backgroundColor: kGold, minimumSize: Size.fromHeight(50.h)),
            child: const Text('Confirm delivery'),
          ),
        ),
      ),
    );
  }
}