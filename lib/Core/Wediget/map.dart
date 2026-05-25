import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../Features/Auth/manager/cubit/get_start_cubit.dart';
import '../../Features/Auth/manager/state/get_start_state.dart';

class MapLayer extends StatelessWidget {
  const MapLayer({super.key, required this.cubit});
  final GetStartCubit cubit;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetStartCubit, GetStartState>(
      buildWhen: (_, s) => s is GetStartLocationChangedState,
      builder: (_, __) => GoogleMap(
        onMapCreated:          (c) => cubit.mapController = c,
        initialCameraPosition: CameraPosition(target: cubit.selectedLocation, zoom: 15),
        onTap:                 cubit.onLocationChanged,
        myLocationButtonEnabled: false,
        zoomControlsEnabled:     false,
        markers: {
          Marker(
            markerId: const MarkerId('user_selection'),
            position: cubit.selectedLocation,
            icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
          ),
        },
      ),
    );
  }
}