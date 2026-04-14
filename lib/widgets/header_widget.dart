import 'package:flutter/material.dart';

class HeaderWidget extends StatelessWidget {
  final String name;
  final String role;
  final int level;

  const HeaderWidget({
    super.key,
    required this.name,
    required this.role,
    required this.level,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blueAccent, Colors.red],
          begin: .topStart,
          end: .bottomEnd,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: EdgeInsets.all(30),
      child: Row(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 100,
                backgroundImage: NetworkImage(
                  "https://picsum.photos/id/237/200/300",
                ),
              ),
              Positioned(
                right: 3,
                bottom: 0,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(999),
                    color: Colors.black,
                  ),
                  child: Text(
                    "Level Anda: $level",
                    style: TextStyle(
                      color: Colors.blue,
                      fontSize: 20,
                      fontWeight: .bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: .bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  role,
                  style: TextStyle(color: Colors.black, fontWeight: .w400),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
