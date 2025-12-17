import 'package:flutter/material.dart';
import '../../utils/color_constants.dart';

class AddTaskProvider extends ChangeNotifier {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  DateTime startDate = DateTime(2025, 1, 1);
  DateTime endDate = DateTime(2025, 12, 30);

  Future<void> pickDate(BuildContext context, bool isStart) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: isStart ? startDate : endDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );

    if (picked != null) {
      if (isStart) {
        startDate = picked;
      } else {
        endDate = picked;
      }
      notifyListeners();
    }
  }

  String formatDate(DateTime date) {
    const months = [
      "Jan", "Feb", "Mar", "Apr", "May", "Jun",
      "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"
    ];
    return "${date.day.toString().padLeft(2, '0')} "
        "${months[date.month - 1]}, ${date.year}";
  }

  Map<String, dynamic> buildTask() {
    return {
      'title': titleController.text,
      'description': descriptionController.text,
      'startDate': formatDate(startDate),
      'endDate': formatDate(endDate),
      'time': '10:00 AM',
      'status': 'Done',
      'icon': Icons.work_outline,
      'color': ColorConstants.pink,
    };
  }

  void clear() {
    titleController.clear();
    descriptionController.clear();
    startDate = DateTime(2025, 1, 1);
    endDate = DateTime(2025, 12, 30);
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }
}
