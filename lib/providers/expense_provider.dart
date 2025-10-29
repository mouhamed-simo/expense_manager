import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';
import 'package:project_coursera/models/expense.dart';
import 'package:project_coursera/models/tag.dart';

import '../models/Category.dart';

class ExpenseProvider with ChangeNotifier {
  final LocalStorage storage;
  List<Expense> _expenses = [];
  List<Category> _categories = [
    Category(id: '1', name: 'Food', isDefault: true),
    Category(id: '2', name: 'Transport', isDefault: true),
    Category(id: '3', name: 'Entertainment', isDefault: true),
    Category(id: '4', name: 'Office', isDefault: true),
    Category(id: '5', name: 'Gym', isDefault: true),
  ];
  List<Tag> _tags = [
     Tag(id: '1', name: 'Breakfast'),
    Tag(id: '2', name: 'Lunch'),
    Tag(id: '3', name: 'Dinner'),
    Tag(id: '4', name: 'Treat'),
    Tag(id: '5', name: 'Cafe'),
    Tag(id: '6', name: 'Restaurant'),
    Tag(id: '7', name: 'Train'),
    Tag(id: '8', name: 'Vacation'),
    Tag(id: '9', name: 'Birthday'),
    Tag(id: '10', name: 'Diet'),
    Tag(id: '11', name: 'MovieNight'),
    Tag(id: '12', name: 'Tech'),
    Tag(id: '13', name: 'CarStuff'),
    Tag(id: '14', name: 'SelfCare'),
    Tag(id: '15', name: 'Streaming'),
  ];

  List<Expense> get expenses => _expenses;
  List<Category> get categories => _categories;
  List<Tag> get tags => _tags;

  ExpenseProvider(this.storage) {
    _loadExpensesFromStorage();
  }

  void _loadExpensesFromStorage() async {
    await storage.ready;
    var storedExpenses = storage.getItem('expenses');
    if (storedExpenses != null) {
      _expenses = List<Expense>.from(
        (storedExpenses as List).map((item) => Expense.fromJson(item)),
      );
    }

    var storedCategories = storage.getItem('categories');
    if (storedCategories != null) {
      _categories = List<Category>.from(
        (storedCategories as List).map((item) => Category.fromJson(item)),
      );
    }
    var storedTags = storage.getItem('tags');
    if (storedTags != null) {
      _tags = List<Tag>.from(
        (storedTags as List).map((item) => Tag.fromJson(item)),
      );
    }
    notifyListeners();
  }

  void _saveExpensesToStorage() {
    storage.setItem('expenses', _expenses.map((e) => e.toJson()).toList());
  }

  void _saveCategoriesToStorage() {
    storage.setItem('categories', _categories.map((c) => c.toJson()).toList());
  }

  void _saveTagsToStorage() {
    storage.setItem('tags', _tags.map((c) => c.toJson()).toList());
  }

  // ======== Expense =======
  void addExpense(Expense expense) {
    _expenses.add(expense);
    _saveExpensesToStorage();
    notifyListeners();
  }

  void addOrUpdateExpense(Expense expense) {
    int index = _expenses.indexWhere((e) => e.id == expense.id);
    if (index != -1) {
      _expenses[index] = expense;
    } else {
      _expenses.add(expense);
    }

    _saveExpensesToStorage();
    notifyListeners();
  }

  void removeExpense(String id) {
    _expenses.removeWhere((expenses) => expenses.id == id);
    _saveExpensesToStorage();
    notifyListeners();
  }

  // ====== Categories =======
  void addCategory(Category category) {
    _categories.add(category);
    _saveCategoriesToStorage();
    notifyListeners();
  }

  void addOrUpdateCategory(Category category) {
    int index = _categories.indexWhere((e) => e.id == category.id);
    if (index != -1) {
      _categories[index] = category;
    } else {
      _categories.add(category);
    }

    _saveCategoriesToStorage();
    notifyListeners();
  }

  void removeCategory(String id) {
    _categories.removeWhere((categories) => categories.id == id);
    _saveCategoriesToStorage();
    notifyListeners();
  }

  // ======= Tags =======

  void addTag(Tag tag) {
    _tags.add(tag);
    _saveTagsToStorage();
    notifyListeners();
  }

  void addOrUpdateTag(Tag tag) {
    int index = _tags.indexWhere((e) => e.id == tag.id);
    if (index != -1) {
      _tags[index] = tag;
    } else {
      _tags.add(tag);
    }

    _saveTagsToStorage();
    notifyListeners();
  }

  void removeTag(String id) {
    _tags.removeWhere((tags) => tags.id == id);
    _saveTagsToStorage();
    notifyListeners();
  }
}
