import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'package:intl/intl.dart';

class TaskListScreen extends StatefulWidget {
  final List<Task> allTasks;

  const TaskListScreen({super.key, required this.allTasks});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  DateTime _selectedDate = DateTime.now();

  String _getFormattedDate() {
    return DateFormat('d MMMM y').format(_selectedDate);
  }

  String _getDayName() {
    return DateFormat('EEEE').format(_selectedDate);
  }

  String _getFilterDateString() {
    return DateFormat('d/M/y').format(_selectedDate);
  }

  bool isSameDay(DateTime d1, DateTime d2) {
    return d1.year == d2.year && d1.month == d2.month && d1.day == d2.day;
  }

  void _changeDate(int days) {
    DateTime newDate = _selectedDate.add(Duration(days: days));
    DateTime today = DateTime.now();

    DateTime todayDateOnly = DateTime(today.year, today.month, today.day);
    DateTime newDateOnly = DateTime(newDate.year, newDate.month, newDate.day);

    if (!newDateOnly.isBefore(todayDateOnly)) {
      setState(() {
        _selectedDate = newDate;
      });
    }
  }

  void _deleteTask(Task task) {
    setState(() {
      widget.allTasks.remove(task);
    });
  }

  @override
  Widget build(BuildContext context) {
    // FILTER TASKS FOR SELECTED DATE
    String filterDate = _getFilterDateString();
    List<Task> filteredTasks = widget.allTasks
        .where((task) => task.date == filterDate)
        .toList();

    // Check boundary for Left Arrow ONLY
    bool isToday = isSameDay(_selectedDate, DateTime.now());

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.only(
              top: 50,
              left: 20,
              right: 20,
              bottom: 30,
            ),
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color(0xFF6A3EEA),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Column(
              children: [
                // Back Button & Title
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      "Tasks",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // --- Date Selector Card ---
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Left arrow (Disable if Today)
                      IconButton(
                        icon: Icon(
                          Icons.arrow_back_ios,
                          color: isToday ? Colors.white30 : Colors.white,
                          size: 18,
                        ),
                        onPressed: isToday
                            ? null
                            : () => _changeDate(-1), // Disable click if Today
                      ),

                      Column(
                        children: [
                          Text(
                            _getDayName(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            _getFormattedDate(),
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),

                      IconButton(
                        icon: const Icon(
                          Icons.arrow_forward_ios,
                          color: Colors.white,
                          size: 18,
                        ),
                        onPressed: () => _changeDate(1),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // --- Task List ---
          Expanded(
            child: filteredTasks.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.event_busy,
                          size: 50,
                          color: Colors.grey.shade300,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "No tasks for ${_getDayName()}",
                          style: TextStyle(
                            color: Colors.grey.shade500,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(20),
                    itemCount: filteredTasks.length,
                    itemBuilder: (context, index) {
                      return _buildTaskCard(filteredTasks[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildTaskCard(Task task) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          // Time Column
          SizedBox(
            width: 60,
            child: Text(
              task.time,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ),

          Container(height: 40, width: 1, color: Colors.grey.shade200),
          const SizedBox(width: 15),

          // Task Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      task.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _buildTag(task.tag1, task.color1, Colors.deepPurple),
                    const SizedBox(width: 8),
                    _buildTag(task.tag2, task.color2, Colors.black87),
                  ],
                ),
              ],
            ),
          ),

          // Delete Button
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.grey),
            onPressed: () => _deleteTask(task),
          ),
        ],
      ),
    );
  }

  Widget _buildTag(String text, Color bgColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor.withOpacity(0.3),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.bold,
          color: textColor,
        ),
      ),
    );
  }
}
