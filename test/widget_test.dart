import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_ecommerce_app/main.dart';
import 'package:flutter_ecommerce_app/src/widgets/BottomNavigationBar/bottom_navigation_bar.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  // Provide a mock asset bundle so Image.asset does not fail in tests
  const List<int> transparentImageBytes = <int>[
    0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A,
    0x00, 0x00, 0x00, 0x0D, 0x49, 0x48, 0x44, 0x52,
    0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01,
    0x08, 0x06, 0x00, 0x00, 0x00, 0x1F, 0x15, 0xC4,
    0x89, 0x00, 0x00, 0x00, 0x0A, 0x49, 0x44, 0x41,
    0x54, 0x78, 0x9C, 0x63, 0xF8, 0xCF, 0xC0, 0x00,
    0x00, 0x04, 0xBF, 0x01, 0xFE, 0xA7, 0x5A, 0xC6,
    0x82, 0x00, 0x00, 0x00, 0x00, 0x49, 0x45, 0x4E,
    0x44, 0xAE, 0x42, 0x60, 0x82,
  ];

  setUpAll(() async {
    final ByteData byteData = ByteData.view(
      Uint8List.fromList(transparentImageBytes).buffer,
    );
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMessageHandler('flutter/assets', (ByteData? message) async {
      return byteData;
    });
  });
  testWidgets('Home screen renders with title and bottom nav', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Products'), findsOneWidget);
    expect(find.byType(CustomBottomNavigationBar), findsOneWidget);
  });

  testWidgets('Tapping a product navigates to detail screen', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());
    await tester.pumpAndSettle();

    final productTitle = find.text('Nike Air Max 200');
    expect(productTitle, findsOneWidget);

    await tester.tap(productTitle);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 700));
    await tester.pumpAndSettle();

    // Detail page shows multiple sections labeled "Available Size"
    expect(find.text('Available Size'), findsWidgets);
  });
}
