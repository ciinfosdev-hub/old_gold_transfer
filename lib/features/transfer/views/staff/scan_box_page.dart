import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../dashboard/widgets/dashboard_widgets.dart';
import 'live_scan_page.dart';


typedef ScannedBox = ({String id, String weight, String date, String branch});

class ScanBoxPage extends StatefulWidget {
  const ScanBoxPage({super.key});

  @override
  State<ScanBoxPage> createState() => _ScanBoxPageState();
}

class _ScanBoxPageState extends State<ScanBoxPage> {
  static const _dark = Color(0xFF80601B);

  final List<ScannedBox> _boxes = [];
  bool _busy = false;

  void _message(String text) => ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(text)));
  String _readWeight(String text) => _find(text, [
    r'\b(\d[\dO]*(?:\.\d+)?)\s*(?:g|gm|gms|grams?)\b',
    r'BOX\s*WEIGHT\s*\n\s*(\d[\dO]*(?:\.\d+)?)',
    r'^\s*(\d[\dO]*(?:\.\d+)?)\s+[9q]\s*$',
  ]).replaceAll(RegExp('o', caseSensitive: false), '0');

  Future<void> _scan() async {
    if (_busy) return;
    setState(() => _busy = true);
    final scan = await Navigator.push<LabelScan>(
      context,
      MaterialPageRoute(
        builder: (_) => LiveScanPage(readWeight: _readWeight),
      ),
    );
    if (!mounted) return;
    setState(() => _busy = false);
    if (scan != null) _addBox(scan.text, scan.barcode);
  }

  // Future<void> _scan() async {
  //   if (_busy) return;
  //   setState(() => _busy = true);
  //   final recognizer = TextRecognizer(script: TextRecognitionScript.latin);
  //   final barcodeScanner = BarcodeScanner();
  //   try {
  //     final photo = await ImagePicker().pickImage(source: ImageSource.camera);
  //     if (photo == null) return;
  //     final image = InputImage.fromFilePath(photo.path);
  //     final result = await recognizer.processImage(image);
  //     final barcodes = await barcodeScanner.processImage(image);
  //     if (!mounted) return;
  //     _addBox(
  //       result.text,
  //       barcodes.isEmpty ? null : barcodes.first.rawValue,
  //     );
  //   } catch (e) {
  //     debugPrint('Scan error: $e');
  //     if (mounted) _message('Could not scan. Please try again.');
  //   } finally {
  //     await recognizer.close();
  //     await barcodeScanner.close();
  //     if (mounted) setState(() => _busy = false);
  //   }
  // }


  String _find(String text, List<String> patterns) {
    for (final pattern in patterns) {
      final match = RegExp(pattern, caseSensitive: false, multiLine: true)
          .firstMatch(text);
      if (match != null) return match.group(1)!;
    }
    return '';
  }

  /// Reads the label details and adds the box straight to the list.
  void _addBox(String text, String? barcode) {
    debugPrint('Barcode: $barcode\nOCR text:\n$text');

    // Box number such as GBX/CKD/2026-27/000005, even if split over lines.
    final printed = RegExp(
      r'GBX\s*/\s*([A-Z]+)\s*/\s*(\d{4})\s*-\s*(\d{2})\s*/\s*(\d{6})',
      caseSensitive: false,
    ).firstMatch(text);

    // The barcode is more reliable than reading the printed number.
    final id = (barcode?.trim() ??
        (printed == null
            ? ''
            : 'GBX/${printed[1]}/${printed[2]}-${printed[3]}/${printed[4]}'))
        .toUpperCase();

    final weight = _find(text, [
      r'\b(\d[\dO]*(?:\.\d+)?)\s*(?:g|gm|gms|grams?)\b',
      r'BOX\s*WEIGHT\s*\n\s*(\d[\dO]*(?:\.\d+)?)',
      // "g" is sometimes read as 9 or q.
      r'^\s*(\d[\dO]*(?:\.\d+)?)\s+[9q]\s*$',
    ]).replaceAll(RegExp('o', caseSensitive: false), '0');
    final date = _find(text, [
      r'\b(\d{1,2}\s+(?:Jan|Feb|Mar|Apr|May|Jun|Jul|Aug|Sep|Oct|Nov|Dec)\s+\d{4})\b',
    ]);
    final branch =
    _find(text, [r'TRANSFER\s*BRANCH\s*\n\s*([A-Z0-9]{2,10})\b']);
    final grams = double.tryParse(weight);

    if (id.isEmpty) {
      _message('Box number not read. Please scan again.');
    } else if (grams == null || grams <= 0) {
      _message('Box weight not read. Please scan again.');
    } else if (_boxes.any((b) => b.id == id)) {
      _message('This box is already added.');
    } else {
      setState(() => _boxes.add((
      id: id,
      weight: grams.toStringAsFixed(3),
      date: date.isEmpty ? 'Not read' : date,
      branch: branch.isEmpty ? 'Not read' : branch.toUpperCase(),
      )));
    }
  }

  Widget _row(String label, String value) => Padding(
    padding: EdgeInsets.symmetric(vertical: 6.h),
    child: Row(children: [
      Expanded(
          flex: 2,
          child: Text(label, style: ts(11, color: Appcolors.grey))),
      Expanded(flex: 3, child: Text(value, style: ts(12, bold: true))),
    ]),
  );

  Widget _boxCard(ScannedBox b) => Container(
    margin: EdgeInsets.only(top: 12.h),
    padding: EdgeInsets.all(14.w),
    decoration: box(),
    child: Column(children: [
      Row(children: [
        Expanded(
          child: Text('✓ Box Scanned Successfully',
              style: ts(13, bold: true, color: const Color(0xFF1E7D45))),
        ),
        IconButton(
          tooltip: 'Remove',
          icon: const Icon(Icons.delete_outline),
          onPressed: () => setState(() => _boxes.remove(b)),
        ),
      ]),
      _row('Box No.', b.id),
      _row('Box Weight', '${b.weight} g'),
      _row('Issue Date', b.date),
      _row('Transfer Branch', b.branch),
    ]),
  );

  @override
  Widget build(BuildContext context) {
    final total =
    _boxes.fold<double>(0, (sum, b) => sum + double.parse(b.weight));

    return Scaffold(
      backgroundColor: Appcolors.background,
      appBar: AppBar(
        backgroundColor: Appcolors.background,
        centerTitle: true,
        title: Text('Scan Box QR', style: ts(18, bold: true)),
      ),
      body: ListView(
        padding: EdgeInsets.all(20.w),
        children: [
          GestureDetector(
            onTap: _scan,
            child: Container(
              height: 240.h,
              decoration: box(color: _dark, border: Colors.transparent),
              child: Center(
                child: _busy
                    ? const CircularProgressIndicator(color: Colors.white)
                    : Column(mainAxisSize: MainAxisSize.min, children: [
                  Icon(Icons.document_scanner_outlined,
                      size: 90.r, color: Appcolors.darkyellow),
                  SizedBox(height: 10.h),
                  Text('Tap to scan box label',
                      style: ts(13, color: Colors.white)),
                ]),
              ),
            ),
          ),
          SizedBox(height: 14.h),
          Text('${_boxes.length} boxes · ${total.toStringAsFixed(3)} g',
              style: ts(14, bold: true)),
          for (final b in _boxes.reversed) _boxCard(b),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 12.h),
          child: Column(mainAxisSize: MainAxisSize.min, children: [

            Row(children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: _busy ? null : _scan,
                  style: OutlinedButton.styleFrom(
                    minimumSize: Size.fromHeight(50.h),
                    foregroundColor: Appcolors.bodytext,
                    backgroundColor: Colors.white,
                  ),
                  child: Text(_boxes.isEmpty ? 'Scan Box' : 'Scan Next Box'),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: FilledButton(
                  onPressed: _busy || _boxes.isEmpty
                      ? null
                      : () => Navigator.pop(context, _boxes),
                  style: FilledButton.styleFrom(
                    minimumSize: Size.fromHeight(50.h),
                    backgroundColor: _dark,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Done'),
                ),
              ),
            ]),
          ]),
        ),
      ),
    );
  }
}