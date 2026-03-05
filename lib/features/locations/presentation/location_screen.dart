import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:locations/core/repositories/loc_repository.dart';
import 'package:url_launcher/url_launcher.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  List myLocations = [];

  Future getMyLocations() async {
    myLocations = await LocationsRepository().getLocations();
    setState(() {});
  }

  Future<void> _launchUrl(latitude, longitude) async {
    final Uri url = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude',
    );
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  void initState() {
    getMyLocations();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: RefreshIndicator(
        onRefresh: () => getMyLocations(),
        child: Column(
          children: [
            Text("data"),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: List.generate(myLocations.length, (i) {
                    return myLocations[i]['name'] != ""
                        ? ListTile(
                            leading: Icon(Iconsax.location),
                            title: Text(myLocations[i]['name']),
                            trailing: IconButton(
                              onPressed: () {
                                _launchUrl(
                                  myLocations[i]['lat'],
                                  myLocations[i]['lng'],
                                );
                              },
                              icon: Icon(Iconsax.map_1),
                            ),
                          )
                        : Container();
                  }),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
