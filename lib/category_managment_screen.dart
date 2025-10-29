import 'package:flutter/material.dart';
import 'package:project_coursera/models/Category.dart';
import 'package:project_coursera/providers/expense_provider.dart';
import 'package:project_coursera/widgets/add_category_dialog.dart';
import 'package:provider/provider.dart';

class CategoryManagmentScreen extends StatelessWidget {
  const CategoryManagmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Manage Categories'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Consumer<ExpenseProvider>(
        builder: (context, provider, child) {
          return ListView.builder(
            itemCount: provider.categories.length,
            itemBuilder: (context, index) {
              final category = provider.categories[index];
              return ListTile(
                title: Text(category.name),
                trailing: IconButton(
                  onPressed: () => provider.removeCategory(category.id),
                  icon: Icon(Icons.delete, color: Colors.red,),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(context: context, builder: (context)=> AddCategoryDialog(onAdd: (newCategory){
                   Provider.of<ExpenseProvider>(context,listen: false).addCategory(newCategory);
                   Navigator.pop(context);
          }));
        },

        tooltip: 'Add New Category',
        child: Icon(Icons.add),
      ),
    );
  }

   
}
