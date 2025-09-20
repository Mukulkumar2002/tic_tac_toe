import 'package:flutter/material.dart';
import '../../core/size_config.dart';

class LegendRow extends StatelessWidget {
  const LegendRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: SizeConfig.h(1)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _legend("X", Colors.redAccent, "Player X"),
          SizedBox(width: SizeConfig.w(4)),
          _legend("O", Colors.lightBlueAccent, "Player O"),
        ],
      ),
    );
  }

  Widget _legend(String mark, Color color, String title) {
    return Row(
      children: [
        CircleAvatar(radius: SizeConfig.sp(3.2), backgroundColor: color, child: Text(mark, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
        SizedBox(width: SizeConfig.w(2)),
        Text(title, style: TextStyle(fontSize: SizeConfig.sp(3.4), color: Colors.white70)),
      ],
    );
  }
}
