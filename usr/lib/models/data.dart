class Subject {
  final String id;
  final String name;
  final String icon;
  final String colorHex;

  const Subject({
    required this.id,
    required this.name,
    required this.icon,
    required this.colorHex,
  });
}

class Worksheet {
  final String id;
  final String subjectId;
  final String title;
  final String description;
  final List<Question> questions;

  const Worksheet({
    required this.id,
    required this.subjectId,
    required this.title,
    required this.description,
    required this.questions,
  });
}

class Question {
  final String id;
  final String text;
  final List<String> options;
  final int correctOptionIndex;

  const Question({
    required this.id,
    required this.text,
    required this.options,
    required this.correctOptionIndex,
  });
}

final List<Subject> dummySubjects = [
  const Subject(id: 's1', name: 'Matematika', icon: '➗', colorHex: '0xFFE3F2FD'),
  const Subject(id: 's2', name: 'IPA', icon: '🔬', colorHex: '0xFFE8F5E9'),
  const Subject(id: 's3', name: 'Bahasa Indonesia', icon: '📚', colorHex: '0xFFFFF3E0'),
];

final List<Worksheet> dummyWorksheets = [
  const Worksheet(
    id: 'w1',
    subjectId: 's1',
    title: 'Pecahan dan Desimal',
    description: 'Kerjakan soal-soal pecahan dasar ini.',
    questions: [
      Question(
        id: 'q1',
        text: 'Berapakah hasil dari 1/2 + 1/4?',
        options: ['3/4', '1/6', '2/6', '1'],
        correctOptionIndex: 0,
      ),
      Question(
        id: 'q2',
        text: 'Bentuk desimal dari 1/2 adalah...',
        options: ['0.2', '0.5', '0.25', '1.2'],
        correctOptionIndex: 1,
      ),
    ],
  ),
  const Worksheet(
    id: 'w2',
    subjectId: 's2',
    title: 'Ekosistem',
    description: 'Lembar kerja tentang rantai makanan dan ekosistem.',
    questions: [
      Question(
        id: 'q3',
        text: 'Organisme yang dapat membuat makanannya sendiri disebut...',
        options: ['Konsumen', 'Produsen', 'Dekomposer', 'Predator'],
        correctOptionIndex: 1,
      ),
    ],
  ),
];
