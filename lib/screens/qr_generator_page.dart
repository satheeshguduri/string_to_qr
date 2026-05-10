import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../controllers/qr_generator_controller.dart';

class QrGeneratorPage extends StatefulWidget {
  const QrGeneratorPage({super.key});

  @override
  State<QrGeneratorPage> createState() => _QrGeneratorPageState();
}

class _QrGeneratorPageState extends State<QrGeneratorPage> {
  late final QrGeneratorController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(QrGeneratorController());
  }

  @override
  void dispose() {
    Get.delete<QrGeneratorController>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('String to QR')),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final horizontalPadding = constraints.maxWidth < 640 ? 20.0 : 32.0;

            return SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: EdgeInsets.fromLTRB(
                horizontalPadding,
                24,
                horizontalPadding,
                32,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 680),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Obx(
                        () => TextField(
                          key: const Key('qr-input-field'),
                          controller: controller.textController,
                          minLines: 3,
                          maxLines: 7,
                          keyboardType: TextInputType.multiline,
                          textInputAction: TextInputAction.newline,
                          onChanged: controller.updateQrData,
                          decoration: InputDecoration(
                            labelText: 'Text',
                            hintText: 'Paste text here',
                            prefixIcon: const Icon(Icons.text_fields),
                            suffixIcon: controller.qrData.value.isEmpty
                                ? null
                                : IconButton(
                                    tooltip: 'Clear',
                                    onPressed: controller.clearText,
                                    icon: const Icon(Icons.close),
                                  ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Obx(() => QrOutputPanel(data: controller.qrData.value)),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class QrOutputPanel extends StatelessWidget {
  const QrOutputPanel({required this.data, super.key});

  final String data;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasData = data.trim().isNotEmpty;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFD6DEE8)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final qrSize = (constraints.maxWidth - 28).clamp(132.0, 320.0);

          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'QR Code',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF18212F),
                ),
              ),
              const SizedBox(height: 18),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 180),
                switchInCurve: Curves.easeOut,
                switchOutCurve: Curves.easeIn,
                child: hasData
                    ? QrCodeFrame(data: data, size: qrSize.toDouble())
                    : QrPlaceholder(size: qrSize.toDouble()),
              ),
            ],
          );
        },
      ),
    );
  }
}

class QrCodeFrame extends StatelessWidget {
  const QrCodeFrame({required this.data, required this.size, super.key});

  final String data;
  final double size;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      key: const ValueKey('qr-code-frame'),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: QrImageView(
        data: data,
        version: QrVersions.auto,
        size: size,
        padding: EdgeInsets.zero,
        gapless: false,
        errorCorrectionLevel: QrErrorCorrectLevel.M,
        backgroundColor: Colors.white,
        eyeStyle: const QrEyeStyle(
          eyeShape: QrEyeShape.square,
          color: Color(0xFF111827),
        ),
        dataModuleStyle: const QrDataModuleStyle(
          dataModuleShape: QrDataModuleShape.square,
          color: Color(0xFF111827),
        ),
        semanticsLabel: 'Generated QR code',
        errorStateBuilder: (context, error) {
          return SizedBox.square(
            dimension: size,
            child: Center(
              child: Text(
                'Text is too long',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.error,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class QrPlaceholder extends StatelessWidget {
  const QrPlaceholder({required this.size, super.key});

  final double size;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox.square(
      key: const ValueKey('qr-placeholder'),
      dimension: size + 28,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.qr_code_2,
                size: _placeholderIconSize(size),
                color: const Color(0xFF64748B),
              ),
              const SizedBox(height: 12),
              Text(
                'Waiting for text',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF475569),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  double _placeholderIconSize(double size) {
    final iconSize = size * 0.38;

    if (iconSize < 72) {
      return 72;
    }

    if (iconSize > 112) {
      return 112;
    }

    return iconSize;
  }
}
