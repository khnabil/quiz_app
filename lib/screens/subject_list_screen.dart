import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';

class SubjectListScreen extends StatelessWidget {
  const SubjectListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Watch the provider to rebuild the list whenever a subject is added or deleted
    final provider = context.watch<AppProvider>();
    final subjects = provider.subjects;

    if (subjects.isEmpty) {
      return Center(
        child: Text(
          'No subjects added yet.',
          style: Theme.of(context).textTheme.titleLarge,
        ),
      );
    }

    return ListView.builder(
      itemCount: subjects.length,
      itemBuilder: (context, index) {
        final subject = subjects[index];

        // REQUIREMENT CHECK: Swipe to delete using Dismissible
        return Dismissible(
          // ObjectKey ensures Flutter tracks this specific object properly when the list changes
          key: ObjectKey(subject),
          direction: DismissDirection.endToStart,
          // REQUIREMENT CHECK: All colors must come from Theme.of(context)
          background: Container(
            color: Theme.of(context).colorScheme.error, // Dynamic red color
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 20),
            child: Icon(
              Icons.delete,
              color: Theme.of(context).colorScheme.onError,
            ),
          ),
          onDismissed: (direction) {
            // Remove the subject using Provider, NO setState!
            context.read<AppProvider>().removeSubject(index);

            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('${subject.name} deleted')));
          },
          child: Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              title: Text(
                subject.name,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              subtitle: Text(
                'Mark: ${subject.mark}',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              trailing: CircleAvatar(
                backgroundColor: Theme.of(context).primaryColor,
                // Using scaffold background color to ensure text is visible without hardcoding Colors.white
                foregroundColor: Theme.of(context).scaffoldBackgroundColor,
                child: Text(
                  subject.grade,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
