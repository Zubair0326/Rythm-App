import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/taskController.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final TaskController controller = Get.find();
  final TextEditingController nameController = TextEditingController();

  // Default values
  String selectedRecurrence = "Daily";
  String selectedPriority = "Low";
  DateTime selectedDate = DateTime.now();
  String selectedTime = "Select Time";

  List<String> priorityOptions = ["Low", "Medium", "High", "Urgent"];
  List<String> recurrenceOptions = ["Daily", "Alternate", "Weekly", "None"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Task"),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // TASK NAME
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Task Name",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            // RECURRENCE
            DropdownButtonFormField(
              value: selectedRecurrence,
              decoration: const InputDecoration(
                labelText: "Recurrence",
                border: OutlineInputBorder(),
              ),
              items: recurrenceOptions.map((e) =>
                  DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (v) => setState(() => selectedRecurrence = v!),
            ),

            const SizedBox(height: 20),

            // PRIORITY
            DropdownButtonFormField(
              value: selectedPriority,
              decoration: const InputDecoration(
                labelText: "Priority",
                border: OutlineInputBorder(),
              ),
              items: priorityOptions.map((e) =>
                  DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (v) => setState(() => selectedPriority = v!),
            ),

            const SizedBox(height: 20),

            // DATE PICKER
            ListTile(
              tileColor: Colors.grey.shade200,
              title: Text("Date: ${selectedDate.toString().split(' ')[0]}"),
              trailing: const Icon(Icons.calendar_month),
              onTap: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: selectedDate,
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2030),
                );
                if (picked != null) setState(() => selectedDate = picked);
              },
            ),

            const SizedBox(height: 20),

            // TIME PICKER
            ListTile(
              tileColor: Colors.grey.shade200,
              title: Text("Time: $selectedTime"),
              trailing: const Icon(Icons.access_time),
              onTap: () async {
                final picked = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                );
                if (picked != null) {
                  setState(() => selectedTime = picked.format(context));
                }
              },
            ),

            const Spacer(),

            // SAVE BUTTON
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {
                controller.addTask(
                  nameController.text.trim(),
                  selectedRecurrence,
                  selectedDate,
                  selectedTime,
                  selectedPriority,
                );

                Get.back(); // close screen
              },
              child: const Text("Add Task"),
            ),
          ],
        ),
      ),
    );
  }
}
