import 'package:flutter/material.dart';
import '../models/data.dart';

class WorksheetScreen extends StatefulWidget {
  final Worksheet worksheet;

  const WorksheetScreen({super.key, required this.worksheet});

  @override
  State<WorksheetScreen> createState() => _WorksheetScreenState();
}

class _WorksheetScreenState extends State<WorksheetScreen> {
  final Map<String, int> _answers = {};

  void _submit() {
    int score = 0;
    for (var q in widget.worksheet.questions) {
      if (_answers[q.id] == q.correctOptionIndex) {
        score++;
      }
    }
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hasil LKPD'),
        content: Text('Anda menjawab benar $score dari ${widget.worksheet.questions.length} soal.'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close dialog
              Navigator.pop(context); // Go back home
            },
            child: const Text('Selesai'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.worksheet.title),
      ),
      body: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.all(16.0),
          itemCount: widget.worksheet.questions.length + 1,
          itemBuilder: (context, index) {
            if (index == widget.worksheet.questions.length) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 24.0),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  onPressed: _answers.length == widget.worksheet.questions.length
                      ? _submit
                      : null,
                  child: const Text('Kumpulkan'),
                ),
              );
            }

            final question = widget.worksheet.questions[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 16.0),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${index + 1}. ${question.text}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ...List.generate(question.options.length, (optIndex) {
                      return RadioListTile<int>(
                        title: Text(question.options[optIndex]),
                        value: optIndex,
                        groupValue: _answers[question.id],
                        onChanged: (val) {
                          setState(() {
                            _answers[question.id] = val!;
                          });
                        },
                      );
                    }),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
