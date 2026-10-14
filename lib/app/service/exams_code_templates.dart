// Templates de critério (exams code) para criar matéria personalizada.
// Source of truth compartilhado com a tabela de ajuda (`structure`).

const String kCustomExamsCodeId = 'CUSTOM';

class ExamsCodeTemplate {
  final String id;
  final String label;
  final String structure;
  final int examCount;
  final int assignmentCount;
  final double examWeight;
  final double assignmentWeight;

  const ExamsCodeTemplate({
    required this.id,
    required this.label,
    required this.structure,
    required this.examCount,
    required this.assignmentCount,
    required this.examWeight,
    required this.assignmentWeight,
  });

  String get dropdownLabel => '$label — $structure';
}

const ExamsCodeTemplate kCustomExamsCodeTemplate = ExamsCodeTemplate(
  id: kCustomExamsCodeId,
  label: 'CUSTOM',
  structure: 'livre',
  examCount: 1,
  assignmentCount: 0,
  examWeight: 1,
  assignmentWeight: 0,
);

/// Opções do seletor (CUSTOM + famílias concretas da tabela de referência).
const List<ExamsCodeTemplate> examsCodeTemplates = [
  kCustomExamsCodeTemplate,
  ExamsCodeTemplate(
    id: 'A',
    label: 'A',
    structure: '0 provas + trabalhos',
    examCount: 0,
    assignmentCount: 1,
    examWeight: 0,
    assignmentWeight: 1,
  ),
  ExamsCodeTemplate(
    id: 'B1',
    label: 'B1',
    structure: '2 provas',
    examCount: 2,
    assignmentCount: 0,
    examWeight: 1,
    assignmentWeight: 0,
  ),
  ExamsCodeTemplate(
    id: 'B2',
    label: 'B2',
    structure: '4 provas',
    examCount: 4,
    assignmentCount: 0,
    examWeight: 1,
    assignmentWeight: 0,
  ),
  ExamsCodeTemplate(
    id: 'B3',
    label: 'B3',
    structure: '1 prova',
    examCount: 1,
    assignmentCount: 0,
    examWeight: 1,
    assignmentWeight: 0,
  ),
  ExamsCodeTemplate(
    id: 'C1',
    label: 'C1',
    structure: 'trabalhos + 2 provas',
    examCount: 2,
    assignmentCount: 1,
    examWeight: 0.5,
    assignmentWeight: 0.5,
  ),
  ExamsCodeTemplate(
    id: 'C2',
    label: 'C2',
    structure: 'trabalhos + 4 provas',
    examCount: 4,
    assignmentCount: 1,
    examWeight: 0.5,
    assignmentWeight: 0.5,
  ),
  ExamsCodeTemplate(
    id: 'C3',
    label: 'C3',
    structure: 'trabalhos + 1 prova',
    examCount: 1,
    assignmentCount: 1,
    examWeight: 0.5,
    assignmentWeight: 0.5,
  ),
  ExamsCodeTemplate(
    id: 'C4',
    label: 'C4',
    structure: 'trabalhos + 2 provas',
    examCount: 2,
    assignmentCount: 1,
    examWeight: 0.5,
    assignmentWeight: 0.5,
  ),
];

ExamsCodeTemplate? examsCodeTemplateById(String? id) {
  if (id == null || id.isEmpty) return null;
  final normalized = id.trim().toUpperCase();
  for (final t in examsCodeTemplates) {
    if (t.id == normalized) return t;
  }
  return null;
}

/// Resolve template a partir de um `examsCode` de matéria (ex.: C4/2015).
ExamsCodeTemplate resolveExamsCodeTemplate(String? examsCode) {
  if (examsCode == null || examsCode.trim().isEmpty) {
    return kCustomExamsCodeTemplate;
  }
  final match = RegExp(r'^([A-Za-z]\d*)').firstMatch(examsCode.trim());
  final family = match?.group(1)?.toUpperCase();
  if (family == null || family.isEmpty) return kCustomExamsCodeTemplate;

  final exact = examsCodeTemplateById(family);
  if (exact != null) return exact;

  // Fallbacks alinhados à tabela de referência (outros B* / C*).
  if (family.startsWith('A')) {
    return examsCodeTemplateById('A')!;
  }
  if (family.startsWith('B')) {
    return examsCodeTemplateById('B1')!;
  }
  if (family.startsWith('C')) {
    return examsCodeTemplateById('C4')!;
  }
  return kCustomExamsCodeTemplate;
}

List<double> equalWeights(int count) {
  if (count <= 0) return const [];
  final each = 1.0 / count;
  return List<double>.generate(count, (i) {
    if (i == count - 1) return 1.0 - each * (count - 1);
    return each;
  });
}
