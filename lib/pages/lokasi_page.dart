import 'dart:async';

import 'package:absensitanggamus/components/cards/appbar_card.dart';
import 'package:absensitanggamus/providers/location_provider.dart';
import 'package:absensitanggamus/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class LokasiPage extends HookConsumerWidget {
  const LokasiPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locationState = ref.watch(locationControllerProvider);

    // ignore: no_leading_underscores_for_local_identifiers
    Completer<GoogleMapController> _controller = Completer();

    // ignore: no_leading_underscores_for_local_identifiers
    void _onMapCreated(GoogleMapController controller) {
      _controller.complete(controller);
    }

    return SafeArea(
      child: Column(
        children: [
          const AppBarCustom(
            title: "Titik Lokasi",
          ),
          locationState.when(data: (data) {
            if (data == null) {
              return const Expanded(child: Center(child: Text('Lokasi belum tersedia')));
            }
            return Expanded(child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ignore: sized_box_for_whitespace
                  ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: SizedBox(
                    width: double.infinity,
                    height: MediaQuery.of(context).size.height * 0.45,
                    child: GoogleMap(
                      scrollGesturesEnabled: false,
                      rotateGesturesEnabled: false,
                      zoomGesturesEnabled: false,
                      zoomControlsEnabled: false,
                      myLocationEnabled: true,
                      myLocationButtonEnabled: false,
                      onMapCreated: _onMapCreated,
                      initialCameraPosition: CameraPosition(
                        target: LatLng(data.latitude, data.longitude),
                        zoom: 15.0,
                      ),
                    ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Titik Koordinat",
                    style: TextStyle(
                      color: AppColors.primaryColor,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 18,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(
                        Radius.circular(14),
                      ),
                      color: AppColors.whiteColor,
                      border: Border.all(
                        color: AppColors.borderColor,
                        width: 1,
                      ),
                    ),
                    child: Text(
                      '${data.latitude}, ${data.longitude}',
                      style: const TextStyle(
                        color: AppColors.blackColor,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ));
          }, error: (error, stackTrace) {
            return Expanded(child: Center(child: Text(error.toString())));
          }, loading: () {
            return const Expanded(
                child: Center(child: CircularProgressIndicator()));
          }),
        ],
      ),
    );
  }
}
