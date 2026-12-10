import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_orgaflow/widgets/app_toast.dart';

void main() {
  Widget buildTestApp(void Function(BuildContext context) onPressed) {
    return MaterialApp(
      home: Scaffold(
        body: Builder(
          builder: (context) => Center(
            child: ElevatedButton(
              onPressed: () => onPressed(context),
              child: const Text('Trigger'),
            ),
          ),
        ),
      ),
    );
  }

  group('showAppSnackBar & AppToast', () {
    testWidgets('mendeteksi kata error secara otomatis', (tester) async {
      await tester.pumpWidget(
        buildTestApp((ctx) => showAppSnackBar(ctx, 'Gagal menyimpan data')),
      );

      await tester.tap(find.text('Trigger'));
      await tester.pump();

      expect(find.text('Gagal menyimpan data'), findsOneWidget);
      expect(find.byIcon(Icons.error_rounded), findsOneWidget);

      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();
    });

    testWidgets('menggunakan tipe success secara default jika bukan kata error', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildTestApp((ctx) => showAppSnackBar(ctx, 'Data berhasil disimpan')),
      );

      await tester.tap(find.text('Trigger'));
      await tester.pump();

      expect(find.text('Data berhasil disimpan'), findsOneWidget);
      expect(find.byIcon(Icons.check_circle_rounded), findsOneWidget);

      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();
    });

    testWidgets('menghormati parameter type eksplisit AppToastType.info', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildTestApp(
          (ctx) => showAppSnackBar(
            ctx,
            'Menyiapkan berkas...',
            type: AppToastType.info,
          ),
        ),
      );

      await tester.tap(find.text('Trigger'));
      await tester.pump();

      expect(find.text('Menyiapkan berkas...'), findsOneWidget);
      expect(find.byIcon(Icons.info_rounded), findsOneWidget);

      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();
    });

    testWidgets('menghormati parameter type eksplisit AppToastType.error', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildTestApp(
          (ctx) => showAppSnackBar(
            ctx,
            'Ukuran berkas maksimal 15 MB.',
            type: AppToastType.error,
          ),
        ),
      );

      await tester.tap(find.text('Trigger'));
      await tester.pump();

      expect(find.text('Ukuran berkas maksimal 15 MB.'), findsOneWidget);
      expect(find.byIcon(Icons.error_rounded), findsOneWidget);

      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();
    });
  });
}
