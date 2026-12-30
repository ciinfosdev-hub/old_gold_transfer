import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../dashboard/widgets/dashboard_widgets.dart';
import '../../data/tarnsfer_data.dart';
import '../../widgets/route_map.dart';
import '../../widgets/transfer_card.dart';
import '../../widgets/transfer_widgets.dart';


List<Transfer> _visible(bool isBm) =>
    store.all.where((t) => isBm || t.staff.contains('Akhil Dev')).toList();

/// Transfer tab: every transfer, including completed ones.
class TransferListTab extends StatelessWidget {
  const TransferListTab({super.key, required this.isBm});
  final bool isBm;

  @override
  Widget build(BuildContext context) => ListView(padding: EdgeInsets.all(20.w), children: [
    Text(isBm ? 'All transfers' : 'My transfers', style: ts(18, bold: true)),
    for (final t in _visible(isBm)) TransferCard(t, isBm: isBm),
  ]);
}

/// Tracking tab: only transfers on the road. BM can switch between them.
class TrackingTab extends StatefulWidget {
  const TrackingTab({super.key, required this.isBm});
  final bool isBm;

  @override
  State<TrackingTab> createState() => _TrackingTabState();
}

class _TrackingTabState extends State<TrackingTab> {
  String? _selected;

  @override
  Widget build(BuildContext context) {
    final live = _visible(widget.isBm).where((t) => t.moving).toList();
    if (live.isEmpty) {
      return const Center(child: Text('No transfer on the road right now.'));
    }
    final current = live.firstWhere((t) => t.id == _selected, orElse: () => live.first);
    return Column(children: [
      Expanded(
        child: RouteMap(
            showDeviation: current.status == Status.rerouteRequested ||
                current.status == Status.rerouted),
      ),
      SizedBox(
        height: 220.h,
        child: ListView(padding: EdgeInsets.all(16.w), children: [
          TransferButton('Open ${current.id}',
              onTap: () => openTransfer(context, current, widget.isBm)),
          for (final t in live)
            TransferCard(t, isBm: widget.isBm, onTap: () => setState(() => _selected = t.id)),
        ]),
      ),
    ]);
  }
}
