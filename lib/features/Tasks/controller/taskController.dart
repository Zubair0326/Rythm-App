import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:rythm/features/Tasks/model/taskModel.dart';

class TaskController extends GetxController {
  var selectedDate = DateTime.now().obs;
  var tasks = <TaskModel>[].obs;

  // Change selected date
  void selectDate(DateTime date) {
    selectedDate.value = date;
  }

  // Add task with full data
  void addTask(String name, String recurrence, DateTime startDate, String time, String priority) {
    if (name.trim().isEmpty) return;

    List<DateTime> generatedDates = [];

    // DAILY
    if (recurrence == 'Daily') {
      for (int i = 0; i < 7; i++) {
        generatedDates.add(startDate.add(Duration(days: i)));
      }
    }

    // ALTERNATE DAYS
    else if (recurrence == 'Alternate') {
      for (int i = 0; i < 14; i += 2) {
        generatedDates.add(startDate.add(Duration(days: i)));
      }
    }

    // WEEKLY
    else if (recurrence == 'Weekly') {
      for (int i = 0; i < 28; i += 7) {
        generatedDates.add(startDate.add(Duration(days: i)));
      }
    }

    // DEFAULT: Single date
    else {
      generatedDates.add(startDate);
    }

    // Add generated tasks
    for (var date in generatedDates) {
      tasks.add(TaskModel(
        name: name,
        recurrence: recurrence,
        date: date,
        time: time,
        priority: priority,
      ));
    }
  }

  // Get total task count for a date (badge on calendar)
  int getTaskCountForDate(DateTime date) {
    return tasks.where((t) =>
        DateFormat('yyyy-MM-dd').format(t.date) ==
        DateFormat('yyyy-MM-dd').format(date)).length;
  }

  // Tasks for selected date
  List<TaskModel> get tasksForSelectedDate {
    return tasks.where((t) =>
        DateFormat('yyyy-MM-dd').format(t.date) ==
        DateFormat('yyyy-MM-dd').format(selectedDate.value)).toList();
  }
}
