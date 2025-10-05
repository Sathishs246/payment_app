import 'dart:io';
import 'package:flutter/material.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'scanner_history.dart';

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> with SingleTickerProviderStateMixin {
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  QRViewController? controller;
  String? scanned;
  bool flashOn = false;
  bool frontCamera = false;

  // scanline animation
  late final AnimationController _scanController;
  late final Animation<double> _scanAnim;

  @override
  void initState() {
    super.initState();
    _scanController = AnimationController(vsync: this, duration: const Duration(milliseconds: 1500));
    _scanAnim = Tween(begin: -1.0, end: 1.0).animate(CurvedAnimation(parent: _scanController, curve: Curves.easeInOut));
    _scanController.repeat(reverse: true);
  }

  @override
  void reassemble() {
    super.reassemble();
    if (Platform.isAndroid) {
      controller?.pauseCamera();
      controller?.resumeCamera();
    } else if (Platform.isIOS) {
      controller?.resumeCamera();
    }
  }

  @override
  void dispose() {
    _scanController.dispose();
    controller?.dispose();
    super.dispose();
  }

  void _onQRViewCreated(QRViewController c) {
    controller = c;
    controller!.scannedDataStream.listen((scanData) {
      if (mounted && scanData.code != null) {
        setState(() => scanned = scanData.code);
        controller!.pauseCamera();
        // return result back after slight delay so user sees scan line
        Future.delayed(const Duration(milliseconds: 250), () {
          Navigator.pop(context, scanned);
        });
      }
    });
  }

  Widget _topControls() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8),
        child: Row(
          children: [
            // gallery placeholder
            IconButton(
              onPressed: () {
                // implement pick image -> decode QR if needed
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Gallery not implemented")));
              },
              icon: const Icon(Icons.photo, color: Colors.white),
            ),
            const Spacer(),
            IconButton(
              onPressed: () async {
                await controller?.toggleFlash();
                bool? f = await controller?.getFlashStatus();
                setState(() => flashOn = f ?? false);
              },
              icon: Icon(flashOn ? Icons.flash_on : Icons.flash_off, color: Colors.white),
            ),
            const SizedBox(width: 6),
            IconButton(
              onPressed: () async {
                await controller?.flipCamera();
                bool? isFront = await controller?.getCameraInfo().then((v) => v == CameraFacing.front);
                // note: some versions may not return camera info; flip toggle state locally
                setState(() => frontCamera = !frontCamera);
              },
              icon: const Icon(Icons.cameraswitch, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bottomNav() {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 18,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // central circular scan button (decorative)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 78,
                height: 78,
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.65),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFC107),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.qr_code_scanner, size: 30, color: Colors.black87),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // tabs: Generate, Scan, History
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 18),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.45),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () {
                      // navigate to generate screen if you have
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Generate tapped")));
                    },
                    child: const Text("Generate", style: TextStyle(color: Colors.white70)),
                  ),
                ),
                Expanded(
                  child: TextButton(
                    onPressed: () {
                      // stay on scan
                    },
                    child: const Text("Scan", style: TextStyle(color: Colors.white)),
                  ),
                ),
                Expanded(
                  child: TextButton(
                    onPressed: () async {
                      final res = await Navigator.push(context, MaterialPageRoute(builder: (_) => const ScannerHistory()));
                      if (res != null) {
                        // optionally handle selected history item
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("History returned: $res")));
                      }
                    },
                    child: const Text("History", style: TextStyle(color: Colors.white70)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // size for the cutout square
    final cutOutSize = MediaQuery.of(context).size.width * 0.72;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // QR Camera view
          QRView(
            key: qrKey,
            overlay: QrScannerOverlayShape( // we'll draw our custom overlay on top, so keep overlay minimal
              borderColor: Colors.transparent,
              cutOutSize: cutOutSize,
            ),
            onQRViewCreated: _onQRViewCreated,
          ),

          // top controls
          _topControls(),

          // custom overlay with rounded cutout and corner accents
          IgnorePointer(
            child: Center(
              child: SizedBox(
                width: double.infinity,
                height: double.infinity,
                child: CustomPaint(
                  painter: _CutoutPainter(
                    cutOutSize: cutOutSize,
                    cornerColor: const Color(0xFFFFC107),
                    backgroundColor: Colors.black.withOpacity(0.55),
                    cornerRadius: 14,
                  ),
                  child: Stack(
                    children: [
                      // animated scan line inside cutout
                      Positioned.fill(
                        child: AnimatedBuilder(
                          animation: _scanController,
                          builder: (context, child) {
                            final offset = _scanAnim.value;
                            final y = (MediaQuery.of(context).size.height - cutOutSize) / 2 + (cutOutSize / 2) + (offset * cutOutSize / 2);
                            return Positioned(
                              left: (MediaQuery.of(context).size.width - cutOutSize) / 2,
                              top: y - 1.5,
                              child: Container(
                                width: cutOutSize,
                                height: 3,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(colors: [
                                    Colors.yellow.withOpacity(0.0),
                                    Colors.yellow.withOpacity(0.9),
                                    Colors.yellow.withOpacity(0.0),
                                  ]),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // scanned text show if available
          if (scanned != null)
            Positioned(
              bottom: 140,
              left: 20,
              right: 20,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(8)),
                child: Text(scanned!, style: const TextStyle(color: Colors.white)),
              ),
            ),

          // bottom nav & center button
          _bottomNav(),
        ],
      ),
    );
  }
}

/// Custom painter to draw a dark overlay with a rounded square cutout and yellow corner accents.
class _CutoutPainter extends CustomPainter {
  final double cutOutSize;
  final double cornerRadius;
  final Color cornerColor;
  final Color backgroundColor;

  _CutoutPainter({
    required this.cutOutSize,
    required this.cornerRadius,
    required this.cornerColor,
    required this.backgroundColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = backgroundColor;
    // draw dark overlay
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);

    // cutout center rect
    final left = (size.width - cutOutSize) / 2;
    final top = (size.height - cutOutSize) / 2;
    final r = RRect.fromRectAndRadius(Rect.fromLTWH(left, top, cutOutSize, cutOutSize), Radius.circular(12));

    // Clear the center (cut out) by using blend mode
    canvas.saveLayer(Rect.fromLTWH(0, 0, size.width, size.height), Paint());
    // draw overlay
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);
    // punch hole
    final clearPaint = Paint()..blendMode = BlendMode.clear;
    canvas.drawRRect(r, clearPaint);
    canvas.restore();

    // draw yellow corner accents
    final cornerPaint = Paint()..color = cornerColor;
    final cornerLen = 28.0;
    final stroke = 6.0;

    // top-left
    canvas.drawRRect(
      RRect.fromRectAndCorners(Rect.fromLTWH(left - stroke/2, top - stroke/2, cornerLen, stroke),
          topLeft: Radius.circular(2)),
      cornerPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndCorners(Rect.fromLTWH(left - stroke/2, top - stroke/2, stroke, cornerLen),
          topLeft: Radius.circular(2)),
      cornerPaint,
    );

    // top-right
    canvas.drawRRect(
      RRect.fromRectAndCorners(Rect.fromLTWH(left + cutOutSize - cornerLen + stroke/2, top - stroke/2, cornerLen, stroke),
          topRight: Radius.circular(2)),
      cornerPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndCorners(Rect.fromLTWH(left + cutOutSize - stroke/2, top - stroke/2, stroke, cornerLen),
          topRight: Radius.circular(2)),
      cornerPaint,
    );

    // bottom-left
    canvas.drawRRect(
      RRect.fromRectAndCorners(Rect.fromLTWH(left - stroke/2, top + cutOutSize - stroke/2, cornerLen, stroke),
          bottomLeft: Radius.circular(2)),
      cornerPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndCorners(Rect.fromLTWH(left - stroke/2, top + cutOutSize - cornerLen + stroke/2, stroke, cornerLen),
          bottomLeft: Radius.circular(2)),
      cornerPaint,
    );

    // bottom-right
    canvas.drawRRect(
      RRect.fromRectAndCorners(Rect.fromLTWH(left + cutOutSize - cornerLen + stroke/2, top + cutOutSize - stroke/2, cornerLen, stroke),
          bottomRight: Radius.circular(2)),
      cornerPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndCorners(Rect.fromLTWH(left + cutOutSize - stroke/2, top + cutOutSize - cornerLen + stroke/2, stroke, cornerLen),
          bottomRight: Radius.circular(2)),
      cornerPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _CutoutPainter oldDelegate) => false;
}
