import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;
  const ExamDetailScreen({required this.exam, super.key});

  String timeLeftString() {
    final now = DateTime.now();
    final diff = exam.dateTime.difference(now);
    final days = diff.inDays;
    final hours = diff.inHours % 24;
    return '${days} дена, ${hours} часа';
  }

  @override
  Widget build(BuildContext context) {
    final isPast = exam.dateTime.isBefore(DateTime.now());
    return Scaffold(
      appBar: AppBar(
        title: const Text("Детали за испит"),
        backgroundColor: Colors.orange,
      ),
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(22),
          padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
          decoration: BoxDecoration(
            color: Colors.greenAccent.shade100,
            borderRadius: BorderRadius.circular(30),
            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 16)],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                exam.subjectName,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 26,
                  color: Colors.teal,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Icon(Icons.calendar_month, color: Colors.orange),
                  const SizedBox(width: 6),
                  Text(
                    'Датум и време: ${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year} - '
                        '${exam.dateTime.hour.toString().padLeft(2, "0")}:${exam.dateTime.minute.toString().padLeft(2, "0")}',
                    style: TextStyle(fontSize: 18, color: Colors.black87),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Icon(Icons.location_city, color: Colors.green),
                  const SizedBox(width: 6),
                  Text(
                    'Простории: ${exam.rooms.join(", ")}',
                    style: TextStyle(fontSize: 18, color: Colors.green.shade700),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Icon(Icons.hourglass_bottom, color: Colors.orange),
                  const SizedBox(width: 6),
                  Text(
                    isPast
                        ? "Испитот е завршен"
                        : "Преостанато време: ${timeLeftString()}",
                    style: TextStyle(fontSize: 19, color: Colors.teal),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
