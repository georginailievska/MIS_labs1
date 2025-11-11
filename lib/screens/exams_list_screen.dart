import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import 'exam_detail_screen.dart';

class ExamsListScreen extends StatelessWidget {
  final String studentIndex = "215050";
  final List<Exam> exams = [
    Exam(subjectName: "Математика 3", dateTime: DateTime(2025, 11, 12, 9, 0), rooms: ["305", "307"]),
    Exam(subjectName: "Програмирање на видео игри", dateTime: DateTime(2025, 11, 15, 14, 0), rooms: ["101"]),
    Exam(subjectName: "Веб програмирање", dateTime: DateTime(2025, 11, 18, 12, 0), rooms: ["201", "203"]),
    Exam(subjectName: "Калкулус", dateTime: DateTime(2025, 11, 1, 10, 0), rooms: ["110"]),
    Exam(subjectName: "Економија за ИКТ инженери", dateTime: DateTime(2025, 11, 2, 8, 0), rooms: ["305"]),
    Exam(subjectName: "Мобилни информациски системи", dateTime: DateTime(2025, 11, 22, 13, 0), rooms: ["213"]),
    Exam(subjectName: "Вовед во науката за податоци", dateTime: DateTime(2025, 11, 3, 11, 15), rooms: ["302"]),
    Exam(subjectName: "Дигитизација", dateTime: DateTime(2025, 11, 5, 15, 30), rooms: ["105"]),
    Exam(subjectName: "Компјутерски мрежи и безбедност", dateTime: DateTime(2025, 11, 30, 9, 45), rooms: ["107"]),
    Exam(subjectName: "Дигитална форензика", dateTime: DateTime(2025, 11, 20, 16, 0), rooms: ["209"])
  ];

  ExamsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));
    return Scaffold(
      appBar: AppBar(
        title: Text('Распоред за испити - $studentIndex'),
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              itemCount: exams.length,
              itemBuilder: (ctx, i) {
                return ExamCard(
                  exam: exams[i],
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (ctx) => ExamDetailScreen(exam: exams[i]),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Chip(
              avatar: const Icon(Icons.format_list_numbered, color: Colors.orange),
              label: Text(
                'Вкупно испити: ${exams.length}',
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.orange.shade700),
              ),
              backgroundColor: Colors.teal.shade100,
            ),
          ),
        ],
      ),
    );
  }
}
