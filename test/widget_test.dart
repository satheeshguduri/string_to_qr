import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qr_flutter/qr_flutter.dart';

import 'package:string_to_qr/main.dart';

void main() {
  testWidgets('generates a QR code as the user types', (tester) async {
    await tester.pumpWidget(const StringToQrApp());

    expect(find.text('String to QR'), findsOneWidget);
    expect(find.text('Waiting for text'), findsOneWidget);
    expect(find.byType(QrImageView), findsNothing);

    await tester.enterText(
      find.byKey(const Key('qr-input-field')),
      'https://example.com',
    );
    await tester.pumpAndSettle();

    expect(find.text('Waiting for text'), findsNothing);
    expect(find.byType(QrImageView), findsOneWidget);
  });
}
