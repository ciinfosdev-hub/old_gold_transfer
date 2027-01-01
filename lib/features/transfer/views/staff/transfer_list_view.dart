import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../dashboard/widgets/dashboard_widgets.dart';

import '../../data/transfer.dart';
import '../../viewmodel/transfer_view_model.dart';
import '../../widgets/transfer_widgets.dart';

class TransferListView extends StatelessWidget {
  const TransferListView({super.key, required this.isBm, required this.onOpen});

  final bool isBm;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final vm = TransferViewModel.instance;
    return ListenableBuilder(
      listenable: vm,
      builder: (_, __) => ListView(padding: EdgeInsets.all(20.w), children: [
        Text(isBm ? 'Branch transfers' : 'My transfers', style: ts(18, bold: true)),
        for (final t in isBm ? vm.trips : [vm.mine])
          Card(
            color: Colors.white,
            margin: EdgeInsets.only(top: 10.h),
            child: ListTile(
              title: Text(t.id, style: ts(13, bold: true)),
              subtitle: Text('Thrissur → ${t.to}\n${t.staff.join(', ')}', style: ts(11)),
              trailing: Text(t.stage.label, style: ts(11, bold: true, color: kBlue)),
              onTap: () {
                vm.select(t);
                onOpen();
              },
            ),
          ),
      ]),
    );
  }
}