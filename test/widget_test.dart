import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pm_tugas_01_4243250045/main.dart';

void main() {
  testWidgets('menampilkan konten utama dan identitas mahasiswa',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Hello, World!'), findsOneWidget);
    expect(find.text('Nama: Rodo Lemuel Nadeak'), findsOneWidget);
    expect(find.text('NIM: 4243250045'), findsOneWidget);
    expect(find.text('Program Studi: Ilmu Komputer'), findsOneWidget);
    expect(find.text('Kelas: PSIK 24C'), findsOneWidget);
    expect(find.widgetWithText(ElevatedButton, 'Tampilkan Pesan'),
        findsOneWidget);
  });

  testWidgets('menampilkan SnackBar ketika tombol ditekan',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.widgetWithText(ElevatedButton, 'Tampilkan Pesan'));
    await tester.pump();

    expect(
      find.text('Selamat datang di aplikasi Flutter!'),
      findsOneWidget,
    );
  });
}
