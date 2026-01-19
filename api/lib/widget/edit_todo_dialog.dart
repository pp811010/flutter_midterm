import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/todo.dart';

class EditTodoDialog extends StatefulWidget {
  final Todo todo;

  const EditTodoDialog({super.key, required this.todo});

  @override
  State<EditTodoDialog> createState() => _EditTodoDialogState();
}

class _EditTodoDialogState extends State<EditTodoDialog> {
  late TextEditingController _nameController;
  late bool _isDone;
  DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.todo.name);
    _isDone = widget.todo.isDone;
    _selectedDate = widget.todo.dueDate;
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Colors.blue[900]!,
              onPrimary: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      title: Row(
        children: [
          Icon(Icons.edit, color: Colors.blue[900]),
          SizedBox(width: 8),
          Text('แก้ไขรายการ'),
        ],
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ชื่องาน
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'ชื่องาน',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                prefixIcon: Icon(Icons.task_alt),
              ),
              autofocus: true,
            ),
            SizedBox(height: 16),

            // สถานะ
            CheckboxListTile(
              title: Text('เสร็จแล้ว'),
              value: _isDone,
              onChanged: (value) {
                setState(() {
                  _isDone = value ?? false;
                });
              },
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              activeColor: Colors.green,
            ),
            SizedBox(height: 8),

            // วันที่
            Text(
              'วันที่กำหนด',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.grey[700],
              ),
            ),
            SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _pickDate,
                    icon: Icon(Icons.calendar_today, size: 18),
                    label: Text(
                      _selectedDate == null
                          ? 'เลือกวันที่'
                          : DateFormat('dd/MM/yyyy').format(_selectedDate!),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.blue[900],
                      side: BorderSide(color: Colors.blue.shade700),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                if (_selectedDate != null) ...[
                  SizedBox(width: 8),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        _selectedDate = null;
                      });
                    },
                    icon: Icon(Icons.clear, color: Colors.red),
                    tooltip: 'ลบวันที่',
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context); // ปิด dialog โดยไม่บันทึก
          },
          child: Text('ยกเลิก'),
        ),
        ElevatedButton(
          onPressed: () {
            if (_nameController.text.trim().isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('กรุณาใส่ชื่องาน')),
              );
              return;
            }

            // ส่งข้อมูลที่แก้ไขกลับไป
            final updatedTodo = Todo(
              id: widget.todo.id,
              name: _nameController.text.trim(),
              isDone: _isDone,
              dueDate: _selectedDate,
            );

            Navigator.pop(context, updatedTodo);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue[900],
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text('บันทึก'),
        ),
      ],
    );
  }
}