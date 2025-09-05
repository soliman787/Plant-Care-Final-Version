import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:plant_care_pre_release/features/auth/presentation/manager/cubits/current_user_cubit/current_user_cubit.dart';
import 'package:plant_care_pre_release/features/crops_map/presentation/views/crops_geography_map_view.dart';
import 'package:plant_care_pre_release/features/home/presentation/views/widgets/home_view_body.dart';
import 'package:plant_care_pre_release/features/profile/presentation/views/profile_view.dart';
import 'package:plant_care_pre_release/generated/assets.dart';
import '../../../chatbot/presentation/views/chatbot_view.dart';
import '../../../sensor_monitoring/presentation/views/sensor_monitoring_view.dart';
import 'package:plant_care_pre_release/features/plant_index/presentation/views/plant_index_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _currentIndex = 0;
  final List<Widget> _body = const [
    HomeViewBody(),
    SensorMonitoringView(),
    PlantIndexView(),
    CropsGeographyMapView(),
    ProfileView(),
  ];

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    context.read<CurrentUserCubit>().getCurrentUser();
    return Scaffold(
      backgroundColor: Colors.black87,
      body: _body[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.developer_board),
            label: 'Sensors',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.spa),
            label: 'Plant Index',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.map_outlined),
            label: 'Crops Map',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle),
            label: 'Account',
          ),
        ],
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.white,
        backgroundColor: Colors.black87,
        type: BottomNavigationBarType.fixed,
      ),
      floatingActionButton: FloatingActionButton(
        elevation: 0,
        onPressed: () {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (context) => const ChatbotView()));
        },
        shape: const CircleBorder(),
        backgroundColor: Colors.transparent,
        child: Container(
          width: 60,
          height: 60,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [Color(0xFF98AFFF), Color(0xFF17EC6C)],
            ),
          ),
          child: Image.asset(Assets.imagesChatBot, width: 50, height: 50),
        ),
      ),
    );
  }
}
