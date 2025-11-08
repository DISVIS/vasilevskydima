import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/task.dart';

class TaskFormScreen extends StatefulWidget {
  final Task? task;

  TaskFormScreen({this.task});

  @override
  _TaskFormScreenState createState() => _TaskFormScreenState();
}

class _TaskFormScreenState extends State<TaskFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _title;
  late String _description;
  late DateTime _dueDate;
  late String _category;

  @override
  void initState() {
    super.initState();
    if (widget.task != null) {
      _title = widget.task!.title;
      _description = widget.task!.description;
      _dueDate = widget.task!.dueDate;
      _category = widget.task!.category;
    } else {
      _title = '';
      _description = '';
      _dueDate = DateTime.now();
      _category = 'Общее';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.task == null ? 'Новая задача' : 'Редактировать')),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: 'Название'),
                initialValue: _title,
                onChanged: (value) => _title = value,
                validator: (value) => value!.isEmpty ? 'Введите название' : null,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Описание'),
                initialValue: _description,
                onChanged: (value) => _description = value,
              ),
              DropdownButtonFormField<String>(
                value: _category,
                items: ['Общее', 'Работа', 'Учёба', 'Личное'].map((e) {
                  return DropdownMenuItem(value: e, child: Text(e));
                }).toList(),
                onChanged: (value) => setState(() => _category = value!),
                decoration: InputDecoration(labelText: 'Категория'),
              ),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final task = Task(
                      id: widget.task?.id,
                      title: _title,
                      description: _description,
                      dueDate: _dueDate,
                      category: _category,
                    );

                    final dao = await DatabaseHelper().taskDao;
                    if (widget.task == null) {
                      await dao.insert(task);
                    } else {
                      await dao.update(task);
                    }

                    Navigator.pop(context);
                  }
                },
                child: Text('Сохранить'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}