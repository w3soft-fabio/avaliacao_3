import 'package:flutter_test/flutter_test.dart';
import 'package:avaliacao_3/main.dart';

void main() {
  testWidgets('O app abre', (tester) async {
    await tester.pumpWidget(const ChamadosApp());
    expect(find.byType(ChamadosApp), findsOneWidget);
  });
}
