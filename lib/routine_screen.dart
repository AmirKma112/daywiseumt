import 'package:flutter/material.dart';

class RoutineScreen extends StatefulWidget {
  const RoutineScreen({super.key});

  @override
  State<RoutineScreen> createState() => _RoutineScreenState();
}

class _RoutineScreenState extends State<RoutineScreen> {
  static List<Routine> morningRoutines = [
    Routine(
      "Morning exercise",
      "6:00",
      Icons.fitness_center_rounded,
      Colors.yellow,
    ),
    Routine("Bath", "7:00", Icons.shower_outlined, Colors.yellow),
  ];

  static List<Routine> afternoonRoutines = [
    Routine("Lunch", "13:00", Icons.restaurant, Colors.deepOrange),
    Routine("Study", "15:00", Icons.menu_book_rounded, Colors.deepOrange),
  ];

  static List<Routine> eveningRoutines = [
    Routine("Dinner", "20:30", Icons.restaurant, const Color(0xFF2962FF)),
    Routine("Sleep", "00:00", Icons.bed, const Color(0xFF2962FF)),
  ];

  // Add Routine
  void _addNewRoutine(String title, String timeString, IconData icon) {
    int hour = 9;
    if (timeString.contains(":")) {
      hour = int.tryParse(timeString.split(":")[0]) ?? 9;
    }

    setState(() {
      if (hour >= 5 && hour < 12) {
        morningRoutines.add(Routine(title, timeString, icon, Colors.yellow));
      } else if (hour >= 12 && hour < 18) {
        afternoonRoutines.add(
          Routine(title, timeString, icon, Colors.deepOrange),
        );
      } else {
        eveningRoutines.add(
          Routine(title, timeString, icon, const Color(0xFF2962FF)),
        );
      }
    });
  }

  // Delete Routine
  void _deleteRoutine(List<Routine> list, int index) {
    setState(() {
      list.removeAt(index);
    });
  }

  // Show Add Modal
  void _showAddRoutineModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25.0)),
      ),
      builder: (context) {
        return AddRoutineForm(onAdd: _addNewRoutine);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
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
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                    size: 28,
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
                const Text(
                  "My Routines",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add, color: Colors.white, size: 30),
                  onPressed: _showAddRoutineModal,
                ),
              ],
            ),
          ),

          // Time Line
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionHeader(Icons.wb_sunny_outlined, Colors.amber),

                  _buildRoutineList(morningRoutines),

                  _buildSectionHeader(
                    Icons.wb_twilight,
                    Colors.deepOrangeAccent,
                  ),
                  _buildRoutineList(afternoonRoutines),

                  _buildSectionHeader(
                    Icons.nightlight_round,
                    const Color(0xFF2962FF),
                  ),
                  _buildRoutineList(eveningRoutines),

                  const SizedBox(height: 50),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 0),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.4),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(icon, color: Colors.white, size: 30),
          ),
        ],
      ),
    );
  }

  Widget _buildRoutineList(List<Routine> routines) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: routines.length,
      itemBuilder: (context, index) {
        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                width: 50,
                child: Center(
                  child: Container(width: 2, color: Colors.grey.shade300),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 15),
                  child: _buildRoutineCard(routines, index),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildRoutineCard(List<Routine> list, int index) {
    final item = list[index];
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: item.color == const Color(0xFF2962FF)
                  ? item.color
                  : item.color.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(
              item.icon,
              color: item.color == const Color(0xFF2962FF)
                  ? Colors.white
                  : item.color,
              size: 24,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  item.time,
                  style: const TextStyle(color: Colors.grey, fontSize: 13),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.black54),
            onPressed: () => _deleteRoutine(list, index),
          ),
        ],
      ),
    );
  }
}

// Add Routine Form
class AddRoutineForm extends StatefulWidget {
  final Function(String, String, IconData) onAdd;

  const AddRoutineForm({super.key, required this.onAdd});

  @override
  State<AddRoutineForm> createState() => _AddRoutineFormState();
}

class _AddRoutineFormState extends State<AddRoutineForm> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _timeController = TextEditingController();

  IconData _selectedIcon = Icons.menu_book_rounded;

  final List<IconData> _icons = [
    Icons.menu_book_rounded,
    Icons.bed,
    Icons.fitness_center,
    Icons.coffee_outlined,
    Icons.restaurant,
    Icons.shower_outlined,
  ];

  void _submit() {
    if (_titleController.text.isNotEmpty && _timeController.text.isNotEmpty) {
      widget.onAdd(_titleController.text, _timeController.text, _selectedIcon);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 20,
        right: 20,
        top: 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(width: 40),
              const Text(
                "Add Routine",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Activity Name
          const Text(
            "Activity Name",
            style: TextStyle(fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _titleController,
            decoration: InputDecoration(
              hintText: "Enter activity name",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 15),
            ),
          ),
          const SizedBox(height: 20),

          // Time Input
          const Text("Time", style: TextStyle(fontWeight: FontWeight.w500)),
          const SizedBox(height: 8),
          TextField(
            controller: _timeController,
            keyboardType: TextInputType.datetime,
            decoration: InputDecoration(
              hintText: "e.g., 07:30 or 14:00",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 15),
            ),
          ),
          const SizedBox(height: 20),

          // Icon Selection
          const Text("Icon", style: TextStyle(fontWeight: FontWeight.w500)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 15,
            runSpacing: 15,
            children: _icons.map((icon) {
              bool isSelected = _selectedIcon == icon;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedIcon = icon;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: isSelected
                          ? const Color(0xFF6A3EEA)
                          : Colors.grey.shade400,
                      width: isSelected ? 2 : 1,
                    ),
                    borderRadius: BorderRadius.circular(10),
                    color: isSelected
                        ? const Color(0xFF6A3EEA).withOpacity(0.1)
                        : Colors.transparent,
                  ),
                  child: Icon(icon, size: 30, color: Colors.black87),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 30),

          // Add Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6A3EEA),
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text(
                "Add Routine",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}

class Routine {
  String title;
  String time;
  IconData icon;
  Color color;

  Routine(this.title, this.time, this.icon, this.color);
}
