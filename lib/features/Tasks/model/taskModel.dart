class TaskModel {
  String name;
  String recurrence;
  DateTime date;
  String time;       
  String priority;   

  TaskModel({
    required this.name,
    required this.recurrence,
    required this.date,
    required this.time,
    required this.priority,
  });
}
