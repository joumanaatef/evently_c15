import 'package:event/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

import '../../../../providers/location_provider.dart';
import '../../../../utils/app_assets.dart';
import '../../../../utils/app_colors.dart';

class MapTab extends StatefulWidget {
  const MapTab({super.key});

  @override
  State<MapTab> createState() => _MapTabState();
}

class _MapTabState extends State<MapTab> {
  late LocationProvider locationProvider;
  @override
  void initState() {
    LocationProvider locationProvider=Provider.of<LocationProvider>(context,listen: false);
    locationProvider.getLocation();
    locationProvider.setLocationListener();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16)),
          backgroundColor:AppColors.primaryLight,
          onPressed: (){
        locationProvider.getLocation();
      },
        child:Image.asset(AppAssets.iconLocation),
      ),
      body: Consumer<LocationProvider>(
          builder: (context, provider, child) => Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                  child:GoogleMap(
                    markers: provider.marker,
                    mapType: MapType.normal,
                   onMapCreated: (mapController){
                      provider.mapController=mapController;
                   },
                   initialCameraPosition: provider.cameraPosition,
                  )
              )
            ],
          ),
              )
    );
  }
}