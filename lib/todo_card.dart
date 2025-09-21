// // ignore_for_file: non_constant_identifier_names

import 'package:finalproject/task_checkbox.dart';
import 'package:flutter/material.dart';

class TodoCard extends StatelessWidget {
  const TodoCard({
    super.key,
    required this.toDo,
    required this.taskMap,
    required this.onTaskChanged,
    required this.callback,
    required this.wide,
  });
  final bool wide;
  final String toDo;
  final Map<String, bool> taskMap;
  final void Function(String, bool) onTaskChanged;
  final VoidCallback callback;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16.0),
      child: Container(
        decoration: BoxDecoration(
          color: Color.fromRGBO(66, 131, 181, 0.1),
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        toDo,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(
                            Icons.checklist,
                            color: Colors.grey,
                            size: 18,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            "${taskMap.length} Tasks",
                            style: const TextStyle(color: Colors.grey),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(
                  color: const Color.fromRGBO(133, 34, 33, 1),
                  onPressed: callback,
                  icon: const Icon(Icons.cancel_outlined),
                ),
              ],
            ),
            const Divider(
              color: Color.fromRGBO(225, 233, 239, 1),
              indent: 8,
              endIndent: 8,
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: taskMap.entries
                  .map(
                    (entry) => TaskCheckbox(
                      key: ValueKey(entry.key),
                      title: entry.key,
                      value: entry.value,
                      onChanged: (checked) =>
                          onTaskChanged(entry.key, checked!),
                      size: 20, // smaller checkbox
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
