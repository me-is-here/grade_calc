import 'package:flutter/material.dart';

class GradeScaleElement extends StatelessWidget {
  const GradeScaleElement({super.key, required this.index, required this.gradeName, required this.gradePoints, required this.onDelete, required this.onEdit});
  final int index;
  final TextEditingController gradeName;
  final TextEditingController gradePoints;
  final VoidCallback onDelete;
  final VoidCallback onEdit;
  @override
  Widget build(BuildContext context) {
    
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: gradeName,
            readOnly: false,
            decoration: InputDecoration(
              border: InputBorder.none,
            ),
          ),
        ),
        Expanded(
          child: TextField(
            controller: gradePoints,
            readOnly: false,
            decoration: InputDecoration(
              border: InputBorder.none,
            ),
          ),
        ),
        IconButton(onPressed: onEdit, icon: Icon(Icons.edit)),
        IconButton(onPressed: onDelete, icon: Icon(Icons.delete, color: Colors.red,)),
      ],
    );
  }
}