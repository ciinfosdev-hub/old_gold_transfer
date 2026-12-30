import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../dashboard/widgets/dashboard_widgets.dart';

import '../data/tarnsfer_data.dart';
import '../views/staff/transfer_page.dart';
import 'transfer_widgets.dart';

void openTransfer(BuildContext context, Transfer t, bool isBm) => Navigator.push(context,
    MaterialPageRoute(builder: (_) => TransferPage(transfer: t, isBm: isBm)));

class TransferCard extends StatelessWidget {
  const TransferCard(this.t, {super.key, required this.isBm, this.onTap});

  final Transfer t;
  final bool isBm;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(top: 10.h),
    child: GestureDetector(
      onTap: onTap ?? () => openTransfer(context, t, isBm),
      child: panel(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(child: Text(t.id, style: ts(14, bold: true))),
            chip(t.status.label, t.status.color.withValues(alpha: 0.12), t.status.color),
          ]),
          SizedBox(height: 6.h),
          Text(t.route, style: ts(12)),
          Text('${t.staff.join(', ')} · ${t.boxes} boxes · ${t.grams.toStringAsFixed(3)} g',
              style: ts(11)),
        ]),
      ),
    ),
  );
}
