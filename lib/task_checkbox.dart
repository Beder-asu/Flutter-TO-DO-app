// // ignore_for_file: non_constant_identifier_names

import 'package:flutter/material.dart';

class TaskCheckbox extends StatelessWidget {
  final String title;
  final bool value;
  final ValueChanged<bool?> onChanged;
  final double size;

  const TaskCheckbox({
    super.key,
    required this.title,
    required this.value,
    required this.onChanged,
    this.size = 24,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged(!value),
      customBorder: const CircleBorder(),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4.0),
        child: Row(
          children: [
            SizedBox(
              width: size,
              height: size,
              child: Checkbox(
                value: value,
                onChanged: onChanged,
                shape: const CircleBorder(),
                checkColor: Colors.green,
                fillColor: WidgetStateProperty.all(Colors.transparent),
                side: WidgetStateBorderSide.resolveWith((states) {
                  if (states.contains(WidgetState.selected)) {
                    return const BorderSide(color: Colors.green, width: 2);
                  }
                  return const BorderSide(color: Colors.grey, width: 2);
                }),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  color: value ? Colors.green : Colors.grey,
                  decoration: value
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                  decorationColor: Colors.green,
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
