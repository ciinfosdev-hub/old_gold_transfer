import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../dashboard/widgets/dashboard_widgets.dart';

import '../../data/transfer.dart';
import '../../viewmode/transfer_view_model.dart';
import '../../widgets/route_map.dart';
import '../../widgets/transfer_widgets.dart';
import 'delivery_confirmation_page.dart';
import 'request_reroute_page.dart';
import 'scan_box_page.dart';

/// Tracking tab for staff: one main button that changes with the trip stage.
class StaffTripView extends StatelessWidget {
  const StaffTripView({super.key});

  TransferViewModel get vm => TransferViewModel.instance;

  Future<void> _next(BuildContext context) async {
    switch (vm.mine.stage) {
      case Stage.assigned:
        final boxes = await Navigator.push<List<ScannedBox>>(
            context, MaterialPageRoute(builder: (_) => const ScanBoxPage()));
        if (boxes == null || boxes.isEmpty) return;
        vm.boxesScanned(boxes.length,
            boxes.fold(0.0, (sum, b) => sum + double.parse(b.weight)));
      case Stage.ready:
        vm.moveTo(Stage.inTransit);
      case Stage.inTransit:
        vm.moveTo(Stage.arrived);
      case Stage.arrived:
        await Navigator.push(context,
            MaterialPageRoute(builder: (_) => const DeliveryConfirmationPage()));
      case Stage.delivered:
        break;
    }
  }

  void _reroute(BuildContext context) => Navigator.push(context,
      MaterialPageRoute(builder: (_) => const RequestReroutePage()));

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: vm,
    builder: (context, _) {
      final t = vm.mine;
      const actions = [
        'Scan boxes',
        'Start trip',
        'I have reached the branch',
        'Confirm delivery',
      ];
      final note = switch (t.reroute) {
        Reroute.none => null,
        Reroute.pending => 'Reroute sent. Waiting for manager approval.',
        Reroute.approved => 'Reroute approved. Follow the new route.',
        Reroute.rejected => 'Reroute rejected. Stay on the assigned route.',
      };
      return Column(children: [
        Expanded(child: RouteMap(showDeviation: t.reroute == Reroute.pending)),
        Flexible(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text('${t.id} · ${t.stage.label}', style: ts(16, bold: true)),
              Text('Thrissur → ${t.to}', style: ts(12)),
              Text('${t.boxes} boxes · ${t.grams.toStringAsFixed(3)} g', style: ts(12)),
              SizedBox(height: 10.h),
              LinearProgressIndicator(
                  value: t.stage.index / 4, color: kBlue, backgroundColor: kLine),
              if (note != null) ...[
                SizedBox(height: 10.h),
                panel(color: const Color(0xFFFCF1DC), child: Text(note, style: ts(12))),
              ],
              SizedBox(height: 12.h),
              if (t.stage != Stage.delivered)
                TransferButton(actions[t.stage.index], onTap: () => _next(context))
              else
                Text('Delivery completed.', style: ts(13, bold: true, color: kGreen)),
              if (t.stage == Stage.inTransit && t.reroute != Reroute.pending)
                TextButton(
                    onPressed: () => _reroute(context),
                    child: const Text('Road blocked? Request reroute')),
            ]),
          ),
        ),
      ]);
    },
  );
}