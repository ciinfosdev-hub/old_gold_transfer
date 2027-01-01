import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../dashboard/widgets/dashboard_widgets.dart';


import '../../data/transfer.dart';
import '../../viewmodel/transfer_view_model.dart';
import '../../widgets/route_map.dart';
import '../../widgets/transfer_widgets.dart';
import '../bm/reroute_request_page.dart';


class BmTrackingView extends StatelessWidget {
  const BmTrackingView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = TransferViewModel.instance;
    return ListenableBuilder(
      listenable: vm,
      builder: (context, _) {
        bool waiting(Transfer t) => t.reroute == Reroute.pending;
        final count = vm.trips.where(waiting).length;
        return Column(children: [
          Expanded(child: RouteMap(showDeviation: waiting(vm.selected))),
          Expanded(
            child: ListView(padding: EdgeInsets.all(16.w), children: [
              if (count > 0) ...[
                TransferButton('Reroute requests ($count)',
                    color: kRed,
                    onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const RerouteRequestsPage()))),
                SizedBox(height: 12.h),
              ],
              for (final t in vm.trips)
                GestureDetector(
                  onTap: () => vm.select(t),
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 10.h),
                    child: panel(
                      border: t == vm.selected ? kBlue : kLine,
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('${t.id} · ${t.stage.label}', style: ts(13, bold: true)),
                        Text('${t.staff.join(', ')} → ${t.to}', style: ts(11)),
                        if (waiting(t))
                          Text('Waiting for route approval', style: ts(11, color: kRed)),
                      ]),
                    ),
                  ),
                ),
            ]),
          ),
        ]);
      },
    );
  }
}