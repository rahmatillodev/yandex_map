import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:yandex_mapkit/yandex_mapkit.dart';

class AppMain extends StatefulWidget {
  const AppMain({super.key});

  @override
  State<AppMain> createState() => _AppMainState();
}

class _AppMainState extends State<AppMain> {
  // final Completer<YandexMapController> _controller =
  //     Completer<YandexMapController>();

  late YandexMapController _mapController;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 3,
              child: YandexMap(
                tiltGesturesEnabled: true,
                rotateGesturesEnabled: true,
                scrollGesturesEnabled: true,
                nightModeEnabled: true,
                onMapCreated: (controller) {
                  _mapController = controller;
                },
                logoAlignment: MapAlignment(
                  horizontal: HorizontalAlignment.left,
                  vertical: VerticalAlignment.top,
                ),
                mapType: MapType.vector,
                onUserLocationAdded: (userLocation) async {
                  return userLocation.copyWith(
                    pin: userLocation.pin.copyWith(
                      icon: PlacemarkIcon.single(
                        PlacemarkIconStyle(
                          image: BitmapDescriptor.fromAssetImage(
                            'assets/images/download.jpeg',
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            Expanded(
              flex: 1,
              child: Column(
                children: [
                  ElevatedButton(
                    onPressed: () async {
                      LocationPermission permission =
                          await Geolocator.checkPermission();
                      if (permission == LocationPermission.denied) {
                        Geolocator.requestPermission();
                      } else if (permission ==
                          LocationPermission.deniedForever) {
                        Geolocator.openAppSettings();
                      }

                      final pos = await Geolocator.getCurrentPosition();
                      await _mapController.toggleUserLayer(
                        visible: true,
                        autoZoomEnabled: true,
                      );
                      await _mapController.moveCamera(
                        CameraUpdate.newCameraPosition(
                          CameraPosition(
                            target: Point(
                              latitude: pos.latitude,
                              longitude: pos.longitude,
                            ),
                            zoom: 15,
                          ),
                        ),
                      );
                    },
                    child: Text('Show user location'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
