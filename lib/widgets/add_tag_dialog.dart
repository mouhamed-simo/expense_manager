import 'package:flutter/material.dart';
import 'package:project_coursera/models/tag.dart';
import 'package:project_coursera/providers/expense_provider.dart';
import 'package:provider/provider.dart';

class AddTagDialog extends StatefulWidget {
  final Function(Tag) onAdd;

  const AddTagDialog({super.key, required this.onAdd});

  @override
  State<AddTagDialog> createState() => _AddTagDialogState();
}

class _AddTagDialogState extends State<AddTagDialog> {
  final TextEditingController _nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Add New Tag'),
      content: TextField(
        controller: _nameController,
        decoration: InputDecoration(labelText: 'Tag Name'),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: Text('Cancel'),
        ),
        TextButton(
          onPressed: () {
            var newTag = Tag(
              id: DateTime.now().toString(),
              name: _nameController.text,
            );
            widget.onAdd(newTag);
            // Update the provider and UI
            Provider.of<ExpenseProvider>(context, listen: false).addTag(newTag);
            // Clear the input field for next input
            _nameController.clear();
            Navigator.of(context).pop();
          },
          child: Text('Add'),
        ),
      ],
    );
  }
   @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }
}
