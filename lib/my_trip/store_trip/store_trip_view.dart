import 'package:flutter/material.dart';
import 'package:flutter_application_1/my_trip/store_trip/store_trip_controller.dart';
class AddTripPage extends StatelessWidget {
  AddTripPage({Key? key}) : super(key: key);

  final TripController _tripController = TripController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _flightDurationController = TextEditingController();
  final TextEditingController _flightDateController = TextEditingController();

  Future<void> _selectDate(BuildContext context) async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      _flightDateController.text = picked.toIso8601String().split('T')[0]; // Format: YYYY-MM-DD
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Create New Trip',
          style: TextStyle(
            color: Colors.white,
            fontFamily: 'Schuyler',
            fontSize: 24,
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
                controller: _flightDurationController,
                labelText: 'Trip Duration',
                icon: Icons.timelapse,
              ),
              const SizedBox(height: 16.0),
              _buildTextField(
                controller: _flightDateController,
                labelText: 'Start Date',
                icon: Icons.calendar_today,
                readOnly: true,
                onTap: () => _selectDate(context),
              ),
              const SizedBox(height: 30.0),
              ElevatedButton.icon(
                onPressed: () {
                  _tripController.createTrip(
                    context,
                    _nameController.text,
                    _descriptionController.text,
                    _flightDurationController.text,
                    _flightDateController.text,
                  );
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
                label: const Text('Add Trip'),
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
    bool readOnly = false,
    void Function()? onTap,
  }) {
    return TextField(
      controller: controller,
      readOnly: readOnly,
      onTap: onTap,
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
