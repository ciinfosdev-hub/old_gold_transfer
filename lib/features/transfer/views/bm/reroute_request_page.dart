import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:old_gold_transfer/features/transfer/views/bm/reroute_approval_page.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../dashboard/widgets/dashboard_widgets.dart';

import '../../data/transfer.dart';
import '../../viewmodel/transfer_view_model.dart';
import '../../widgets/transfer_widgets.dart';


class RerouteRequestsPage extends StatelessWidget {
  const RerouteRequestsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = TransferViewModel.instance;
    return Scaffold(
      backgroundColor: Appcolors.background,
      appBar: transferAppBar('Reroute Requests'),
      body: ListenableBuilder(
        listenable: vm,
        builder: (_, __) {
          final requests =
          vm.trips.where((t) => t.reroute == Reroute.pending).toList();
          if (requests.isEmpty) {
            return Center(child: Text('No pending requests', style: ts(13)));
          }
          return ListView(padding: EdgeInsets.all(20.w), children: [
            for (final t in requests)
              Padding(
                padding: EdgeInsets.only(bottom: 12.h),
                child: panel(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(t.id, style: ts(14, bold: true)),
                    Text('${t.staff.join(', ')} → ${t.to}', style: ts(11)),
                    SizedBox(height: 8.h),
                    Text(t.reason, style: ts(12, color: kRed)),
                    SizedBox(height: 10.h),
                    Row(children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => vm.decide(t, false),
                          child: const Text('Reject'),
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: FilledButton(
                          style: FilledButton.styleFrom(backgroundColor: kGold),
                          onPressed: () {
                            vm.select(t);
                            vm.decide(t, true);
                            Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                    builder: (_) =>
                                        RerouteApprovedPage(transferId: t.id)));
                          },
                          child: const Text('Approve'),
                        ),
                      ),
                    ]),
                  ]),
                ),
              ),
          ]);
        },
      ),
    );
  }
}