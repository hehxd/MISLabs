import 'package:material_ui/material_ui.dart';
import '../models/exam.dart';

class ExamDetailScreen extends StatelessWidget {
    final Exam exam;

    const ExamDetailScreen({
        super.key,
        required this.exam,
    });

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

    String _getRemainingTime() {
        final now = DateTime.now();
        final difference = exam.dateTime.difference(now);

        if (difference.isNegative) {
            return 'Испитот е поминат';
        }

        final days = difference.inDays;
        final hours = difference.inHours % 24;
        return '$days дена, $hours часа';
    }


    @override 
    Widget build(BuildContext context) {
        final isPassed = exam.dateTime.isBefore(DateTime.now());
        final accentColor = isPassed ? Colors.grey.shade700 : Colors.blue.shade700;

        return Scaffold(
            appBar: AppBar(
                title: const Text('Детали за испит'),
                centerTitle: true,
                backgroundColor: accentColor,
                foregroundColor: Colors.white,
            ),
            body: Padding(
                padding: const EdgeInsets.all(16),
                child: Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                    ),
                    child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                                Text(
                                    exam.subjectName,
                                    style: const TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                    ),
                                ),
                                const Divider(height: 28),
                                _buildDetailRow(
                                    icon: Icons.calendar_today,
                                    label: 'Датум',
                                    value: _formatDate(exam.dateTime),
                                    color:accentColor,
                                ),
                                const SizedBox(height: 14),
                                _buildDetailRow(
                                    icon: Icons.access_time,
                                    label: 'Време',
                                    value: _formatTime(exam.dateTime),
                                    color: accentColor
                                ),
                                const SizedBox(height: 14),
                                _buildDetailRow(
                                    icon: Icons.location_on,
                                    label: 'Простории',
                                    value: exam.rooms.join(', '),
                                    color: accentColor,
                                ),
                                const Divider(height: 28),
                                Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.all(14),
                                    decoration: BoxDecoration(
                                        color: isPassed ? Colors.grey.shade200 : Colors.blue.shade50,
                                        borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Row(
                                        children: [
                                            Icon(Icons.hourglass_bottom, color: accentColor),
                                            const SizedBox(width: 10),
                                            Expanded(
                                                child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                        Text(
                                                            'Преостанато време',
                                                            style: TextStyle(
                                                                fontSize: 13,
                                                                color: Colors.grey.shade700,
                                                            ),
                                                        ),
                                                        const SizedBox(height: 2),
                                                        Text(
                                                            _getRemainingTime(),
                                                            style: TextStyle(
                                                                fontSize: 17,
                                                                fontWeight: FontWeight.bold,
                                                                color: accentColor,
                                                            ),
                                                        ),
                                                    ],
                                                ),
                                            ),
                                        ],
                                    ),
                                ),
                            ],
                        ),
                    ),
                ),
            ),
        );
  }




Widget _buildDetailRow ({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
}) {
    return Row(
        children: [
            Icon(icon, size: 20, color: color),
            const SizedBox(width: 10),
            Text(
                '$label: ',
                style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                ),
            ),
            Expanded(
                child: Text(
                    value,
                    style: const TextStyle(fontSize: 16),
                ),
            ),
        ],
    );
}

}
