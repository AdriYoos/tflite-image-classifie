// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:tflite/main.dart';
import 'package:tflite/service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    ServicesBinding.instance.defaultBinaryMessenger.setMockMessageHandler(
      'flutter/assets',
      (ByteData? message) async {
        final String? key = const StringCodec().decodeMessage(message);
        if (key == 'assets/models/labels.txt') {
          final bytes = utf8.encode('label0\nlabel1\n');
          return ByteData.view(Uint8List.fromList(bytes).buffer);
        }
        return null;
      },
    );
  });

  tearDownAll(() {
    ServicesBinding.instance.defaultBinaryMessenger.setMockMessageHandler(
      'flutter/assets',
      null,
    );
  });

  testWidgets('Muestra botones de imagen y cámara', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp(tfService: TFService()));
    await tester.pumpAndSettle();

    expect(find.text('Seleccionar Imagen'), findsOneWidget);
    expect(find.text('Tomar Foto'), findsOneWidget);
    expect(find.text('Ejecutar Modelo'), findsOneWidget);
  });
}
