import 'package:flutter/foundation.dart';

import '../data/transfer.dart';





/// In-memory data shared by staff and BM. Swap for a repository when the API is ready.
class TransferViewModel extends ChangeNotifier {
  TransferViewModel._();
  static final instance = TransferViewModel._();

  final trips = [
    Transfer('GT-20261234', 'Ernakulam Branch', ['Akhil Dev'], 2, 48.750),
    Transfer('GT-20261233', 'Regional Office', ['Staff A', 'Staff B'], 5, 102.480,
        stage: Stage.inTransit),
  ];

  late Transfer selected = trips.first;
  Transfer get mine => trips.first;

  void select(Transfer t) {
    selected = t;
    notifyListeners();
  }

  void boxesScanned(int count, double grams) {
    mine
      ..boxes = count
      ..grams = grams
      ..stage = Stage.ready;
    notifyListeners();
  }

  void moveTo(Stage stage) {
    mine.stage = stage;
    notifyListeners();
  }

  void requestReroute(String reason) {
    mine
      ..reroute = Reroute.pending
      ..reason = reason;
    notifyListeners();
  }

  void decide(Transfer t, bool approved) {
    t.reroute = approved ? Reroute.approved : Reroute.rejected;
    notifyListeners();
  }
}