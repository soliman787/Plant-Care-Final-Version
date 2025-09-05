import 'package:flutter/material.dart';
import 'package:plant_care_pre_release/features/sensor_monitoring/presentation/views/widgets/air_quality_card.dart';
import 'package:plant_care_pre_release/features/sensor_monitoring/presentation/views/widgets/device_card.dart';
import 'package:plant_care_pre_release/features/sensor_monitoring/presentation/views/widgets/sensor_card.dart';
import 'package:plant_care_pre_release/generated/assets.dart';

import '../../../../core/widgets/custom_gradient_button.dart';

class SensorMonitoringView extends StatefulWidget {
  const SensorMonitoringView({Key? key}) : super(key: key);

  @override
  State<SensorMonitoringView> createState() => _SensorMonitoringViewState();
}

class _SensorMonitoringViewState extends State<SensorMonitoringView> {

List<SensorCardItem> sensorCardItems = [
  SensorCardItem(value: '40 ℃ ', title: 'Temperature', image: Assets.imagesThermometer, color: Color(0xFFD99500), icon: Icons.thermostat_sharp, iconColor: Color(0xFFAC3100)),
  SensorCardItem(value: '35%', title: 'Soil Moisture', image: Assets.imagesWaterdrop, color: Color(0xFF5B420A), icon: Icons.water_drop, iconColor: Color(0xFFD1B900)),
  SensorCardItem(value: '15%', title: 'Humidity', image: Assets.imagesRainyUmbrella, color: Color(0xFF00658A), icon: Icons.water_drop_outlined, iconColor: Color(0xFF005EFF)),
  SensorCardItem(value: 'yes', title: 'Motion', image: Assets.imagesTreeGrowth, color: Color(0xFF49EB41), icon: Icons.water, iconColor: Color(0xFF593922)),
];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     body: SafeArea(
       child: SingleChildScrollView(
         child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          Padding(
            padding: const EdgeInsets.all(30),
            child: Text('Sensor Monitoring',style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold),),
          ),
          DeviceCard(),
          Padding(
            padding: const EdgeInsets.all(30),
            child: Text('Sensor Monitoring',style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold),),
          ),     
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: GridView.count(
              shrinkWrap: true,
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 2,
              physics: NeverScrollableScrollPhysics(),
              children: List.generate(4, (index) => SensorCard(title: sensorCardItems[index].title, image: sensorCardItems[index].image, color: sensorCardItems[index].color, icon: sensorCardItems[index].icon, value: sensorCardItems[index].value, iconColor: sensorCardItems[index].iconColor,)),
            ),
          ),
          SizedBox(height: 20,),
          // Weather Card UI
          AirQualityCard(),
          SizedBox(height: 20,),
            Center(
              child: CustomGradientButton(onPressed: (){},      width: 320,
                height: 56, text: 'Order Device',),
            ),
            SizedBox(height: 20,),


          ]
          ,),
       ),
     ),
    );
  }
}




class SensorCardItem{
  final String title;
  final String value;
  final String image;
  final Color color;
  final IconData icon;
  final Color iconColor;

  SensorCardItem( {required this.iconColor,required this.value,required this.title, required this.image, required this.color, required this.icon});
}

