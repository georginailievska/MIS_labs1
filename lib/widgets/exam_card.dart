import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  ExamCard({required this.exam, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final isPast = exam.dateTime.isBefore(now);

    final Color cardBg = isPast ? Colors.pink.shade100 : Colors.greenAccent.shade100;
    final Color titleColor = Colors.teal.shade700;
    final Color textColor = Colors.orange.shade700;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      child: Card(
        color: cardBg,
        elevation: 8,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: ListTile(
          onTap: onTap,
          leading: CircleAvatar(
            radius: 28,
            backgroundColor: isPast ? Colors.pinkAccent : Colors.tealAccent,
            child: Icon(Icons.school, color: Colors.white),
          ),
          title: Text(
            exam.subjectName,
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: titleColor,
            ),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.access_time, size: 16, color: Colors.orangeAccent),
                  const SizedBox(width: 4),
                  Text(
                    '${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year}  ${exam.dateTime.hour.toString().padLeft(2,"0")}:${exam.dateTime.minute.toString().padLeft(2,"0")}',
                    style: TextStyle(color: textColor, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(Icons.location_on, size: 16, color: Colors.green),
                  const SizedBox(width: 4),
                  Text(
                    'Простории: ${exam.rooms.join(", ")}',
                    style: TextStyle(color: Colors.green.shade700),
                  ),
                ],
              ),
            ],
          ),
          trailing: isPast
              ? Icon(Icons.task_alt, color: Colors.pink, size: 30)
              : Icon(Icons.watch_later, color: Colors.teal, size: 30),
        ),
      ),
    );
  }
}
