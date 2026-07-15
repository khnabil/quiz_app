import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';

class AddSubjectScreen extends StatelessWidget {
  // Not a const constructor because we are initializing controllers below
  AddSubjectScreen({super.key});

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _markController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      // REQUIREMENT CHECK: Form validates empty name and invalid marks
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Subject Name'),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Subject name cannot be empty';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _markController,
              decoration: const InputDecoration(labelText: 'Mark (0-100)'),
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Mark cannot be empty';
                }
                final mark = int.tryParse(value);
                if (mark == null || mark < 0 || mark > 100) {
                  return 'Please enter a valid number between 0 and 100';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                // Pulls the primary color from the active theme
                backgroundColor: Theme.of(context).primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              onPressed: () {
                // Trigger form validation
                if (_formKey.currentState!.validate()) {
                  final name = _nameController.text.trim();
                  final mark = int.parse(_markController.text.trim());

                  // Send data to Provider
                  context.read<AppProvider>().addSubject(name, mark);

                  // Clear the form
                  _nameController.clear();
                  _markController.clear();

                  // Show a success message
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Subject added successfully!'),
                    ),
                  );
                }
              },
              child: const Text('Save Subject', style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}
