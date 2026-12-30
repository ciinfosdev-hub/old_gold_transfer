import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../dashboard/widgets/dashboard_widgets.dart';
import 'transfer_widgets.dart';

/// Static placeholder map. Replace with a real map SDK later.
class RouteMap extends StatelessWidget {
  const RouteMap({super.key, this.showDeviation = false});

  final bool showDeviation;

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (_, c) {
    Widget at(double x, double y, Widget child) => Positioned(
      left: x * c.maxWidth,
      top: y * c.maxHeight,
      child: FractionalTranslation(
          translation: const Offset(-0.5, -0.5), child: child),
    );
    Widget pin(Color color) =>
        Icon(Icons.location_on, color: color, size: 28.r);
    Widget place(String name) => Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 5.h),
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(20.r)),
      child: Text(name, style: ts(11, bold: true)),
    );

    return Stack(children: [
      Positioned.fill(child: CustomPaint(painter: _MapPainter(showDeviation))),
      at(0.80, 0.08, place('Thrissur')),
      at(0.80, 0.16, pin(kGreen)),
      at(0.16, 0.84, pin(kRed)),
      at(0.16, 0.93, place('Ernakulam')),
      if (showDeviation)
        at(0.63, 0.40, Icon(Icons.error, color: kRed, size: 32.r)),
    ]);
  });
}

class _MapPainter extends CustomPainter {
  _MapPainter(this.showDeviation);

  final bool showDeviation;

  @override
  void paint(Canvas canvas, Size s) {
    Offset p(double x, double y) => Offset(x * s.width, y * s.height);
    Paint line(Color color, double width) => Paint()
      ..color = color
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    canvas.clipRect(Offset.zero & s);
    canvas.drawRect(Offset.zero & s, Paint()..color = const Color(0xFFEEF0EA));

    final road = line(Colors.white, 4);
    canvas.drawLine(p(0, 0.20), p(1, 0.47), road);
    canvas.drawLine(p(0.20, 0), p(0.44, 1), road);
    canvas.drawLine(p(0, 0.73), p(1, 0.57), road);
    canvas.drawLine(p(0, 0.93), p(1, 0.10), road);
    canvas.drawLine(p(0.80, 0), p(0.65, 1), road);

    final river = Path()
      ..moveTo(0, s.height * 0.52)
      ..cubicTo(s.width * 0.30, s.height * 0.35, s.width * 0.55,
          s.height * 0.85, s.width, s.height * 0.78);
    canvas.drawPath(river, line(const Color(0xFFBFDFEA), 8));

    final route = Path()..moveTo(s.width * 0.80, s.height * 0.19);
    void curve(double a, double b, double c, double d, double x, double y) =>
        route.cubicTo(a * s.width, b * s.height, c * s.width, d * s.height,
            x * s.width, y * s.height);
    curve(0.80, 0.34, 0.55, 0.29, 0.51, 0.42);
    curve(0.49, 0.56, 0.53, 0.60, 0.43, 0.66);
    curve(0.30, 0.74, 0.39, 0.86, 0.16, 0.89);
    canvas.drawPath(route, line(kBlue, 4));

    if (!showDeviation) return;
    final off = Path()
      ..moveTo(s.width * 0.63, s.height * 0.40)
      ..quadraticBezierTo(
          s.width * 0.60, s.height * 0.62, s.width * 0.40, s.height * 0.61);
    final dash = line(kRed, 3);
    for (final m in off.computeMetrics()) {
      for (double d = 0; d < m.length; d += 12) {
        canvas.drawPath(m.extractPath(d, d + 7), dash);
      }
    }
  }

  @override
  bool shouldRepaint(_MapPainter old) => old.showDeviation != showDeviation;
}
