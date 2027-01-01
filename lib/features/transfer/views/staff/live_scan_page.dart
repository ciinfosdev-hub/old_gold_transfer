import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_mlkit_barcode_scanning/google_mlkit_barcode_scanning.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

typedef LabelScan = ({String text, String? barcode});


class LiveScanPage extends StatefulWidget {
  const LiveScanPage({super.key, required this.readWeight});

  final String Function(String text) readWeight;

  @override
  State<LiveScanPage> createState() => _LiveScanPageState();
}

class _LiveScanPageState extends State<LiveScanPage> {
  final _recognizer = TextRecognizer(script: TextRecognitionScript.latin);
  final _barcodeScanner = BarcodeScanner();

  CameraController? _camera;
  Future<void>? _job; // frame currently being processed
  bool _done = false;
  String _lastKey = '';
  int _matches = 0;
  String _status = 'Point the camera at the box label';

  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
    CameraController? controller;
    try {
      final cameras = await availableCameras();
      final back = cameras.firstWhere(
            (c) => c.lensDirection == CameraLensDirection.back,
        orElse: () => cameras.first,
      );
      controller = CameraController(
        back,
        ResolutionPreset.high,
        enableAudio: false,
        imageFormatGroup: Theme.of(context).platform == TargetPlatform.android
            ? ImageFormatGroup.nv21
            : ImageFormatGroup.bgra8888,
      );
      await controller.initialize();
      await controller.lockCaptureOrientation(DeviceOrientation.portraitUp);
      if (!mounted) {
        await controller.dispose();
        return;
      }
      setState(() => _camera = controller);
      await controller.startImageStream((image) {
        // Skip frames while the previous one is still being read.
        if (_job != null || _done) return;
        _job = _process(image, back).whenComplete(() => _job = null);
      });
    } catch (e) {
      debugPrint('Camera error: $e');
      if (mounted) {
        setState(() => _status = 'Could not open the camera.');
      }
    }
  }

  Future<void> _process(CameraImage frame, CameraDescription camera) async {
    try {
      final rotation =
      InputImageRotationValue.fromRawValue(camera.sensorOrientation);
      final format = InputImageFormatValue.fromRawValue(frame.format.raw);
      if (rotation == null || format == null || frame.planes.length != 1) {
        return;
      }

      final image = InputImage.fromBytes(
        bytes: frame.planes.first.bytes,
        metadata: InputImageMetadata(
          size: Size(frame.width.toDouble(), frame.height.toDouble()),
          rotation: rotation,
          format: format,
          bytesPerRow: frame.planes.first.bytesPerRow,
        ),
      );

      final barcodes = await _barcodeScanner.processImage(image);
      final text = (await _recognizer.processImage(image)).text;
      if (!mounted || _done) return;

      final barcode = barcodes.isEmpty ? null : barcodes.first.rawValue;
      final printed = RegExp(
        r'GBX\s*/\s*[A-Z]+\s*/\s*\d{4}\s*-\s*\d{2}\s*/\s*\d{6}',
        caseSensitive: false,
      ).firstMatch(text);
      final id = barcode ?? printed?.group(0);
      final weight = widget.readWeight(text);

      if (id == null || weight.isEmpty) {
        if (id != null) {
          setState(() => _status = 'Code found. Show the weight too.');
        }
        return;
      }

      // Require the same reading twice to avoid OCR mistakes.
      final key = '$id|$weight';
      _matches = key == _lastKey ? _matches + 1 : 1;
      _lastKey = key;

      // Give the date and branch a few more frames to appear.
      final hasDetails = RegExp(r'\d{1,2}\s+[A-Za-z]{3}\s+\d{4}')
          .hasMatch(text) &&
          RegExp(r'TRANSFER\s*BRANCH', caseSensitive: false).hasMatch(text);

      if ((_matches >= 2 && hasDetails) || _matches >= 5) {
        _done = true;
        HapticFeedback.mediumImpact();
        Navigator.pop<LabelScan>(context, (text: text, barcode: barcode));
      }
    } catch (e) {
      debugPrint('Frame error: $e');
    }
  }

  Future<void> _release() async {
    _done = true;
    await _job;
    final camera = _camera;
    if (camera != null) {
      if (camera.value.isStreamingImages) await camera.stopImageStream();
      await camera.dispose();
    }
    await _recognizer.close();
    await _barcodeScanner.close();
  }

  @override
  void dispose() {
    _release();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final camera = _camera;
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: const Text('Scan Box Label'),
      ),
      body: Column(children: [
        Expanded(
          child: Center(
            child: camera == null
                ? const CircularProgressIndicator(color: Colors.white)
                : CameraPreview(camera),
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(_status,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white)),
          ),
        ),
      ]),
    );
  }
}