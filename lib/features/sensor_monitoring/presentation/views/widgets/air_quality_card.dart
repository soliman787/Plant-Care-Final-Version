import 'package:flutter/material.dart';

import '../../../../../generated/assets.dart';

class AirQualityCard extends StatelessWidget {
  const AirQualityCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Container(
        height: 110,
        decoration: BoxDecoration(
          color: Color(0xFFB3E6FF), // light blue background
          borderRadius: BorderRadius.circular(12),
        ),
        child: Stack(
          children: [

            Padding(

              padding: const EdgeInsets.only(left: 10, top: 10, bottom: 10,right: 10  ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Air Quality',
                    style: TextStyle(
                      color: Colors.black87,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 15),
                  Row(
                    children: [
                      Icon(Icons.air_rounded, color: Colors.black, size: 22),
                      SizedBox(width: 6),
                      Text(
                        '25 %',
                        style: TextStyle(
                          color: Colors.black87,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Positioned(
              right: -30,
              bottom: -45 ,
              child: Image.asset(
                Assets.imagesCloudySun, // Replace with your actual asset path
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
