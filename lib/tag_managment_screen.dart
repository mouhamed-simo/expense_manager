import 'package:flutter/material.dart';
import 'package:project_coursera/models/tag.dart';
import 'package:project_coursera/providers/expense_provider.dart';
import 'package:project_coursera/widgets/add_tag_dialog.dart';
import 'package:provider/provider.dart';

class TagManagmentScreen extends StatelessWidget {
  const TagManagmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Manage Tags'),
        backgroundColor:
            Colors.deepPurple, // Themed color similar to your inspirations
        foregroundColor: Colors.white,
      ),
      body: Consumer<ExpenseProvider>(
        builder: (context, provider, child) {
          return ListView.builder(
            itemCount: provider.tags.length,
            itemBuilder: (context, index) {
              final tag = provider.tags[index];
              return ListTile(
                title: Text(tag.name),
                trailing: IconButton(
                  onPressed: () {
                    // remove the Tag
                    provider.removeTag(tag.id);
                  },
                  icon: Icon(Icons.delete, color: Colors.red),
                ),
              );
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => AddTagDialog(
              onAdd: (newTag) {
                Provider.of<ExpenseProvider>(
                  context,
                  listen: false,
                ).addTag(newTag);
                Navigator.pop(
                  context,
                ); // Close the dialog after adding the new tag
              },
            ),
          );
        },
        tooltip: 'Add NewTag',
        child: Icon(Icons.add),
      ),
    );
  }
}
