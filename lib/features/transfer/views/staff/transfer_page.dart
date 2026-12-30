import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:old_gold_transfer/features/transfer/views/staff/scan_box_page.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../dashboard/widgets/dashboard_widgets.dart';
import '../../data/tarnsfer_data.dart';
import '../../widgets/route_map.dart';
import '../../widgets/transfer_card.dart';
import '../../widgets/transfer_widgets.dart';



/// One page per transfer. Its buttons change with the status and the role.
class TransferPage extends StatelessWidget {
  const TransferPage({super.key, required this.transfer, required this.isBm});

  final Transfer transfer;
  final bool isBm;

  /// Moves to [next] only after every box is scanned.
  Future<void> _scanThen(BuildContext context, Status next) async {
    final messenger = ScaffoldMessenger.of(context);
    final boxes = await Navigator.push<List<ScannedBox>>(
        context, MaterialPageRoute(builder: (_) => const ScanBoxPage()));
    if (boxes == null) return;
    if (boxes.length != transfer.boxes) {
      messenger.showSnackBar(SnackBar(
          content: Text('Scanned ${boxes.length} of ${transfer.boxes} boxes. Scan all to continue.')));
      return;
    }
    store.update(transfer, next);
  }

  Future<void> _reroute(BuildContext context) async {
    final reason = await showModalBottomSheet<String>(
      context: context,
      builder: (sheet) => SafeArea(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          for (final r in ['Road blocked', 'Road closed', 'Heavy traffic', 'Vehicle problem'])
            ListTile(title: Text(r), onTap: () => Navigator.pop(sheet, r)),
        ]),
      ),
    );
    if (reason != null) store.update(transfer, Status.rerouteRequested, reason);
  }

  List<Widget> _actions(BuildContext context) {
    final t = transfer;
    if (isBm) {
      if (t.status != Status.rerouteRequested) return [];
      return [
        TransferButton('Approve Reroute', onTap: () => store.update(t, Status.rerouted)),
        TransferButton('Reject', color: Colors.white, onTap: () => store.update(t, Status.inTransit)),
      ];
    }
    return switch (t.status) {
      Status.assigned => [
        TransferButton('Scan Boxes and Start', onTap: () => _scanThen(context, Status.inTransit)),
      ],
      Status.inTransit || Status.rerouted => [
        TransferButton('I Have Arrived', onTap: () => store.update(t, Status.arrived)),
        TransferButton('Request Reroute', color: Colors.white, onTap: () => _reroute(context)),
      ],
      Status.arrived => [
        TransferButton('Verify Boxes and Confirm Delivery',
            onTap: () => _scanThen(context, Status.delivered)),
      ],
      _ => [],
    };
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: store,
    builder: (context, _) {
      final t = transfer;
      final step = switch (t.status) {
        Status.assigned => 0,
        Status.arrived => 2,
        Status.delivered => 3,
        _ => 1,
      };
      final actions = _actions(context);
      return Scaffold(
        backgroundColor: Appcolors.background,
        appBar: transferAppBar(t.id),
        body: ListView(padding: EdgeInsets.all(20.w), children: [
          TransferCard(t, isBm: isBm, onTap: () {}),
          SizedBox(height: 14.h),
          Row(children: [
            for (final (i, name) in ['Assigned', 'In Transit', 'Arrived', 'Delivered'].indexed)
              Expanded(
                child: Column(children: [
                  Container(height: 4, color: i <= step ? kGold : kLine),
                  SizedBox(height: 4.h),
                  Text(name, style: ts(10, bold: i == step)),
                ]),
              ),
          ]),
          SizedBox(height: 14.h),
          SizedBox(
            height: 260.h,
            child: RouteMap(
                showDeviation: t.status == Status.rerouteRequested ||
                    t.status == Status.rerouted),
          ),
          SizedBox(height: 12.h),
          panel(
            child: Text('BM route: Thrissur → Puthur → Angamaly → Ernakulam\n86.4 km · 1 hr 52 min',
                style: ts(12)),
          ),
          if (t.status == Status.rerouteRequested) ...[
            SizedBox(height: 10.h),
            panel(
              color: const Color(0xFFFCE8E7),
              child: Text(
                  '${t.reason}. ${isBm ? 'Approve or reject this reroute.' : 'Waiting for BM approval.'}',
                  style: ts(12, color: kRed)),
            ),
          ],
        ]),
        bottomNavigationBar: actions.isEmpty
            ? null
            : SafeArea(
          child: Padding(
            padding: EdgeInsets.all(20.w),
            child: Column(mainAxisSize: MainAxisSize.min, spacing: 10.h, children: actions),
          ),
        ),
      );
    },
  );
}
