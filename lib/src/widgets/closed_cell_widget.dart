import 'package:flutter/material.dart';

class ClosedCellWidget extends StatelessWidget {
  const ClosedCellWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: Colors.white, width: 2),
          left: BorderSide(color: Colors.white, width: 2),
          right: BorderSide(color: Colors.grey.shade700, width: 2),
          bottom: BorderSide(color: Colors.grey.shade700, width: 2),
        ),
      ),
    );
  }
}
