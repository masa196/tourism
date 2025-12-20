import 'package:flutter/material.dart';
import 'package:flutter_application_1/my_trip/store_activity/store_act_controller.dart';
class AddActPage extends StatefulWidget {
  const AddActPage({Key? key}) : super(key: key);

  @override
  _AddActPageState createState() => _AddActPageState();
}

class _AddActPageState extends State<AddActPage> {
  final ActivityController _activityController = ActivityController();
  final TextEditingController _tripIdController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _actDurationController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Add New Activity',
          style: TextStyle(
            color: Colors.white,
            fontFamily: 'Schuyler',
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        elevation: 5,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Image.asset(
                'assets/images/airplane_2200326.png',
                width: 120,
                height: 120,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 20.0),
              _buildTextField(
                controller: _tripIdController,
                labelText: 'Trip ID',
                icon: Icons.map,
              ),
              const SizedBox(height: 16.0),
              _buildTextField(
                controller: _nameController,
                labelText: 'Name',
                icon: Icons.text_fields,
              ),
              const SizedBox(height: 16.0),
              _buildTextField(
                controller: _descriptionController,
                labelText: 'Description',
                icon: Icons.description,
              ),
              const SizedBox(height: 16.0),
              _buildTextField(
                controller: _actDurationController,
                labelText: 'Activity Duration',
                icon: Icons.timelapse,
              ),
              const SizedBox(height: 30.0),
              ElevatedButton.icon(
                onPressed: () {
                  int tripId = int.parse(_tripIdController.text);
                  List<Map<String, String>> activities = [
                    {
                      'name': _nameController.text,
                      'description': _descriptionController.text,
                      'act_duration': _actDurationController.text,
                    }
                  ];
                  _activityController.createActivities(context, tripId, activities);
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 20),
                  textStyle: const TextStyle(fontSize: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  primary: Colors.blueAccent, // لون الخلفية
                  elevation: 5, // تأثير الظل
                ),
                icon: const Icon(Icons.add, size: 24),
                label: const Text('Add Activity'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String labelText,
    required IconData icon,
  }) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.blueAccent),
        labelText: labelText,
        labelStyle: const TextStyle(color: Colors.blueAccent),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: const BorderSide(
            color: Colors.blueAccent,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: const BorderSide(
            color: Colors.blueAccent,
            width: 2.0,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      ),
      cursorColor: Colors.blueAccent,
    );
  }
}
