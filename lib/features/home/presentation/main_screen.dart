import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:iconsax/iconsax.dart';
import 'package:latlong2/latlong.dart';
import 'package:locations/core/repositories/loc_repository.dart';
import 'package:locations/core/theme/app_colors.dart';
import 'package:locations/features/locations/presentation/location_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;
  PageController pageController = PageController();
  double lat = 0.0;
  double lng = 0.0;
  LatLng? initialCenter;
  List<LatLng> locations = [];
  List<Marker> setMarkers = [];
  List getMarkers = [];

  Future getCurrentLocation() async {
    LocationPermission locationPermission = await Geolocator.checkPermission();
    if (locationPermission == LocationPermission.denied) {
      await Geolocator.requestPermission();
    }
    Position cPosition = await Geolocator.getCurrentPosition();
    getMarkers = await LocationsRepository().getLocations();
    setState(() {
      initialCenter = LatLng(cPosition.latitude, cPosition.longitude);
      setMarkers.add(
        Marker(
          point: LatLng(cPosition.latitude, cPosition.longitude),
          child: Icon(Iconsax.location_tick, color: Colors.red),
        ),
      );
      for (var loc in getMarkers) {
        setMarkers.add(
          Marker(
            point: LatLng(double.parse(loc['lat']), double.parse(loc['lng'])),
            width: 80,
            height: 80,
            child: Column(
              children: [Icon(Iconsax.location), Text(loc['name'])],
            ),
          ),
        );
      }
    });
  }

  @override
  void initState() {
    getCurrentLocation();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        centerTitle: true,
        title: Text("خريطتك", style: TextStyle(color: Colors.white)),
        backgroundColor: AppColors.primaryColor,
      ),
      body: PageView(
        controller: pageController,
        onPageChanged: (val) {
          setState(() {
            currentIndex = val;
          });
        },
        children: [
          FlutterMap(
            options: MapOptions(
              initialCenter: initialCenter ?? LatLng(25.2675749, 51.4297599),
              initialZoom: 19.0,
              onTap: (tapPosition, point) async {
                final resName = await Dio().get(
                  'https://nominatim.openstreetmap.org/reverse',
                  queryParameters: {
                    'lat': point.latitude,
                    'lon': point.longitude,
                    'format': 'json',
                  },
                  options: Options(headers: {'User-Agent': 'YourAppNameHere'}),
                );
                setState(() {
                  setMarkers.add(
                    Marker(
                      point: point,
                      width: 80,
                      height: 80,
                      child: Column(
                        children: [
                          Icon(Iconsax.location),
                          Text(
                            resName.data['display_name'].toString().split(
                              ',',
                            )[0],
                          ),
                        ],
                      ),
                    ),
                  );
                  LocationsRepository().addLocations(
                    point.latitude.toString(),
                    point.longitude.toString(),
                    
                  );
                });
              },
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.locations',
              ),
              MarkerLayer(markers: setMarkers),
            ],
          ),
          LocationScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: AppColors.secondaryColor,
        labelTextStyle: WidgetStatePropertyAll(TextStyle(color: Colors.white)),
        selectedIndex: currentIndex,
        onDestinationSelected: (val) {
          setState(() {
            currentIndex = val;
          });
          pageController.animateToPage(
            currentIndex,
            duration: Duration(milliseconds: 500),
            curve: Curves.easeInOut,
          );
        },
        destinations: [
          NavigationDestination(
            icon: Icon(
              Iconsax.map_1,
              color: currentIndex == 0 ? Colors.black : Colors.white,
            ),
            label: "خريطتي",
          ),
          NavigationDestination(
            icon: Icon(
              Iconsax.location,
              color: currentIndex == 1 ? Colors.black : Colors.white,
            ),
            label: "مواقعي",
          ),
        ],
      ),
    );
  }
}
