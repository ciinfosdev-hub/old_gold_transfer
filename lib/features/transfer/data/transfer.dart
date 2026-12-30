enum Stage { assigned, ready, inTransit, arrived, delivered }

enum Reroute { none, pending, approved, rejected }

extension StageLabel on Stage {
  String get label =>
      const ['Assigned', 'Ready to start', 'In transit', 'Arrived', 'Delivered'][index];
}

class Transfer {
  Transfer(this.id, this.to, this.staff, this.boxes, this.grams,
      {this.stage = Stage.assigned});

  final String id, to;
  final List<String> staff;
  int boxes;
  double grams;
  Stage stage;
  Reroute reroute = Reroute.none;
  String reason = '';
}