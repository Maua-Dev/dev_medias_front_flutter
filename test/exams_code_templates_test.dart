import 'package:dev_medias_front_flutter/app/service/exams_code_templates.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('equalWeights soma 1', () {
    expect(equalWeights(0), isEmpty);
    expect(equalWeights(1), [1.0]);
    final two = equalWeights(2);
    expect(two.length, 2);
    expect((two[0] + two[1] - 1.0).abs() < 1e-9, isTrue);
    final three = equalWeights(3);
    expect((three.reduce((a, b) => a + b) - 1.0).abs() < 1e-9, isTrue);
  });

  test('resolveExamsCodeTemplate mapeia famílias', () {
    expect(resolveExamsCodeTemplate(null).id, kCustomExamsCodeId);
    expect(resolveExamsCodeTemplate('C4/2015').id, 'C4');
    expect(resolveExamsCodeTemplate('B1').id, 'B1');
    expect(resolveExamsCodeTemplate('B9').id, 'B1'); // outros B*
    expect(resolveExamsCodeTemplate('A*').id, 'A');
  });

  test('templates têm descrição no dropdown', () {
    final c3 = examsCodeTemplateById('C3')!;
    expect(c3.dropdownLabel, contains('C3'));
    expect(c3.dropdownLabel, contains('trabalhos'));
    expect(c3.examCount, 1);
    expect(c3.assignmentCount, 1);
  });
}
