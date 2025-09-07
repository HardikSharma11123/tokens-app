import 'package:flutter/material.dart';

Widget buildModernAppBar() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Column(
        children: [
          Text(
            'Send Money',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.5,
            ),
          ),
          Container(
            height: 2,
            width: 40,
            margin: EdgeInsets.only(top: 4),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [Colors.cyan, Colors.blue]),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
      Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    ],
  );
}
