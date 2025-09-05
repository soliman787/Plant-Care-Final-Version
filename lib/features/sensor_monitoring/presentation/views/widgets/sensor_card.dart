import 'package:flutter/material.dart';

class SensorCard extends StatelessWidget {

  final String title;
  final String value;
  final String image;
  final Color color;
  final Color iconColor;
  final IconData icon;

  const SensorCard({super.key, required this.title, required this.image, required this.color, required this.icon, required this.value, required this.iconColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 10, top: 10, bottom: 10,right: 10  ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(icon, color: iconColor, size: 28),
                    SizedBox(width: 6),
                    Text(
                      value,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            right: -20,
            bottom: -28 ,
            child: Image.asset(
              image,
              width: 110,
              height: 110,
            ),
          ),
        ],
      ),
    );
  }
}
