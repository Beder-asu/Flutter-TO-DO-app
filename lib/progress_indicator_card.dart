import 'package:flutter/material.dart';

class ProgressIndicatorCard extends StatelessWidget {
  final int current;
  final int total;
  final String label;

  const ProgressIndicatorCard({
    Key? key,
    required this.current,
    required this.total,
    required this.label,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double percent = (total == 0) ? 0 : current / total;
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: Color.fromRGBO(236, 243, 248, 1),
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label, style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            SizedBox(
              width: 80,
              height: 80,
              child: CircularProgressIndicator(
                strokeCap: StrokeCap.round,
                strokeWidth: 10,
                value: percent,
                valueColor: AlwaysStoppedAnimation<Color>(
                  Color.fromRGBO(66, 131, 181, 1),
                ),
                backgroundColor: Color.fromRGBO(213, 222, 228, 1),
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  width: 15,
                  height: 15,
                  child: CircleAvatar(
                    backgroundColor: Color.fromRGBO(66, 131, 181, 1),
                  ),
                ),
                SizedBox(width: 4),
                Text("Done"),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  width: 15,
                  height: 15,
                  child: CircleAvatar(
                    backgroundColor: Color.fromRGBO(213, 222, 228, 1),
                  ),
                ),
                SizedBox(width: 4),
                Text("Pending"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
