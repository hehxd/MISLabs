import 'package:material_ui/material_ui.dart';
import '../models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({
    super.key,
    required this.exam,
    required this.onTap,
  });

  bool get _isPassed => exam.dateTime.isBefore(DateTime.now());

  String _formatDate( DateTime dt ) {
    final day = dt.day.toString().padLeft(2,'0');  
    final month = dt.month.toString().padLeft(2, '0');
    return '$day.$month.${dt.year}';
  }

  String _formatTime( DateTime dt ) {
    final hour = dt.hour.toString().padLeft(2,'0');
    final minute = dt.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  @override
  Widget build(BuildContext context) {
    final cardColor = _isPassed ? Colors.grey.shade200 : Colors.blue.shade50;
    final accentColor = _isPassed ? Colors.grey.shade600 : Colors.blue.shade700;
    
    return Card(
      color: cardColor,
      elevation: _isPassed? 1 : 3,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: _isPassed ? Colors.grey.shade400 : Colors.blue.shade200,
          width: 1,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      exam.subjectName,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: _isPassed ? Colors.grey.shade800 : Colors.black87,
                      ),
                    ),
                  ),
                  Icon(
                  _isPassed ? Icons.check_circle_outline : Icons.schedule,
                  color: accentColor,
                  size: 20,
                  ),
              ],
            ),
          const SizedBox(height: 10),
          Row(
            children: [
              Icon(Icons.calendar_today, size: 16, color: accentColor),
              const SizedBox(width: 6),
              Text(
                _formatDate(exam.dateTime),
                style: TextStyle(color: Colors.grey.shade800),
              ),
              const SizedBox(width: 16),
              Icon(Icons.access_time, size: 16, color: accentColor),
              const SizedBox(width: 6),
              Text(
                _formatTime(exam.dateTime),
                style: TextStyle(color: Colors.grey.shade800),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.location_on, size: 16, color: accentColor),
              const SizedBox(width: 6),
              Expanded(
                child:Text(
                  exam.rooms.join(', '),
                  style: TextStyle(color: Colors.grey.shade800),
                )
              )
            ],
          ),
          ],
        ),
      ),
    ),
    );
  }
}