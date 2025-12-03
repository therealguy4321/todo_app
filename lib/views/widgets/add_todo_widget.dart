import 'package:flutter/material.dart';
import 'package:todo_app/views/widgets/container_widget.dart';

class AddTodoWidget extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final VoidCallback onAdd;

  const AddTodoWidget({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              focusNode: focusNode,
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: 'Add a new task...',
                hintStyle: TextStyle(color: Colors.grey),
                contentPadding: EdgeInsets.symmetric(horizontal: 8),
              ),
              onSubmitted: (value) {
                if (value.trim().isNotEmpty) {
                  onAdd();
                }
              },
            ),
          ),
          IconButton(
            icon: const Icon(
              Icons.add_circle,
              color: Colors.blue,
              size: 32,
            ),
            onPressed: onAdd,
            tooltip: 'Add task or focus text field',
          ),
        ],
      ),
    );
  }
}