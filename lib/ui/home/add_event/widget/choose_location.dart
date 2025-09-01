import 'package:event/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

import '../../../../providers/location_provider.dart';
import '../../../../utils/app_assets.dart';
import '../../../../utils/app_colors.dart';

class ChooseLocation extends StatefulWidget {
  const ChooseLocation({super.key});

  @override
  State<ChooseLocation> createState() => _ChooseLocationState();
}

class _ChooseLocationState extends State<ChooseLocation> {
  late LocationProvider locationProvider;

  @override
  void initState() {
    super.initState();
    locationProvider = Provider.of<LocationProvider>(context, listen: false);
    locationProvider.getLocation();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<LocationProvider>(
      builder: (context, provider, child) => Scaffold(
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: GoogleMap(
                onTap: (location) {
                  locationProvider.setEventLocation(location);
                  Navigator.pop(context);
                },
                markers: provider.marker,
                mapType: MapType.normal,
                onMapCreated: (mapController) {
                  provider.mapController = mapController;
                },
                initialCameraPosition: provider.cameraPosition,
              ),
            ),
            Container(
              height: 60,
              width: double.infinity,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
              ),
              child: Text(
                'Tap on Location to select',
                style: AppStyles.medium20White,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

