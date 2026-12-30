import 'package:flutter/material.dart';

enum Status {
  assigned('Assigned', Color(0xFFC99A28)),
  inTransit('In Transit', Color(0xFF5145D6)),
  rerouteRequested('Reroute Pending', Color(0xFFD93A34)),
  rerouted('Rerouted', Color(0xFF5145D6)),
  arrived('Arrived', Color(0xFFC99A28)),
  delivered('Delivered', Color(0xFF1E7D45));

  const Status(this.label, this.color);
  final String label;
  final Color color;
}

class Transfer {
  Transfer(this.id, this.staff, this.boxes, this.grams, this.status);
  final String id;
  final List<String> staff;
  final int boxes;
  final double grams;
  Status status;
  String? reason;

  String get route => 'Thrissur → Ernakulam';
  bool get moving => status != Status.assigned && status != Status.delivered;
}

/// Sample data in memory. The API will replace this class later.
class TransferStore extends ChangeNotifier {
  final all = [
    Transfer('GT-20261234', ['Akhil Dev'], 2, 48.750, Status.assigned),
    Transfer('GT-20261233', ['Anu Raj', 'Vishnu K'], 5, 102.480, Status.inTransit),
  ];

  // Hardcoded logged-in staff until login has an API.
  Transfer? get mine => all
      .where((t) => t.staff.contains('Akhil Dev') && t.status != Status.delivered)
      .firstOrNull;

  void update(Transfer t, Status status, [String? reason]) {
    t.status = status;
    t.reason = reason ?? t.reason;
    notifyListeners();
  }
}

final store = TransferStore();
