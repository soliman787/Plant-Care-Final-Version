import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:plant_care_pre_release/features/crops_map/data/repos/crops_map_repo_impl.dart';

import '../../manager/cubit/crops_georaphy_map_cubit.dart';
import '../../../../../core/services/geo_location_services.dart';


class CropsGeographyMapViewBody extends StatelessWidget {
  const CropsGeographyMapViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
              extendBodyBehindAppBar: true, // important!
        body: BlocProvider<CropsGeographyMapCubit>(
          create: (context) => CropsGeographyMapCubit(
            GeolocationService(),
            CropsMapRepoImpl(),
          )..loadMapData(),
          child: BlocBuilder<CropsGeographyMapCubit, CropsGeographyMapState>(
            builder: (context, state) {
              if (state is CropsGeographyMapLoading) {
                return Center(child: CircularProgressIndicator());
              } else if (state is CropsGeographyMapLoaded) {
                return Stack(
                  children: [
                    FlutterMap(
                      options: MapOptions(
                        initialCenter: LatLng(26.8206, 30.8025), // Always center on Egypt
                        initialZoom: 6.0,
                      ),
                      children: [
                        TileLayer(
                          urlTemplate: "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                          subdomains: ['a', 'b', 'c'],
                        ),
                        MarkerLayer(
                          markers: [
                            // User Location Marker
                         Marker(
  width: 50.0,
  height: 50.0,
  point: LatLng(29.0661, 31.0994), // Corn - Beni Suef
  child: Image.asset('assets/images/corn.png'),
),
Marker(
  width: 50.0,
  height: 50.0,
  point: LatLng(31.1107, 30.9391), // Rice - Kafr El-Sheikh
  child: Image.asset('assets/images/rice.png'),
),
Marker(
  width: 50.0,
  height: 50.0,
  point: LatLng(30.5877, 31.5020), // Cotton - Sharkia (Zagazig)
  child: Image.asset('assets/images/cotton.png'),
),
Marker(
  width: 50.0,
  height: 50.0,
  point: LatLng(30.5852, 32.2654), // Tomato - Ismailia
  child: Image.asset('assets/images/tomato.png'),
),
Marker(
  width: 50.0,
  height: 50.0,
  point: LatLng(30.9157, 30.2904), // Potato - Beheira (Nubaria)
  child: Image.asset('assets/images/potato.png'),
),
Marker(
  width: 50.0,
  height: 50.0,
  point: LatLng(30.4663, 31.1848), // Citrus - Qalyubia (Banha)
  child: Image.asset('assets/images/lemon.png'),
),
Marker(
  width: 50.0,
  height: 50.0,
  point: LatLng(30.7865, 31.0004), // Wheat - Gharbia (Tanta)
  child: Image.asset('assets/images/wheat.png'),
),
Marker(
  width: 50.0,
  height: 50.0,
  point: LatLng(30.2969, 31.2060), // Strawberry - Qalyubia (Qaha)
  child: Image.asset('assets/images/strawberry.png'),
),
Marker(
  width: 50.0,
  height: 50.0,
  point: LatLng(25.6872, 32.6396), // Grape - Luxor
  child: Image.asset('assets/images/grape.png'),
),
Marker(
  width: 50.0,
  height: 50.0,
  point: LatLng(26.1551, 32.7160), // Sugarcane - Qena
  child: Image.asset('assets/images/sugarcane.png'),
),
                          ],
                        ),
                      ],
                    ),
                    Positioned(
                      left: 16,
                      bottom: 16,
                      child: FloatingActionButton(
                        elevation: 0,
                        shape: const CircleBorder(),
                        backgroundColor: Colors.transparent,
                        onPressed: () => context.read<CropsGeographyMapCubit>().loadMapData(),
                        child: Container(
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [Color(0xFF98AFFF), Color(0xFF17EC6C)],
                            ),
                          ),
                          child: const Icon(Icons.refresh, size: 50),
                        ),
                      ),
                    ),
                  ],
                );
              } else if (state is CropsGeographyMapError) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: SizedBox(
                        height: 100,
                        child: Card(
                        
                          color: Colors.red,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(child: Text(state.message))
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    TextButton(
                      onPressed: () => context.read<CropsGeographyMapCubit>().loadMapData(), 
                      child: Text("Reload Map", style: TextStyle(color: Colors.white))
                    ),
                  ],
                );
              }
              return Container();
            },
          ),
        ),
      ),
    );
  }
}
