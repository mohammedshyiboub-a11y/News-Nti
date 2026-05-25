import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../data/models/user_model.dart';
import '../../data/repo/get_start_repo.dart';
import '../state/get_start_state.dart';

class GetStartCubit extends Cubit<GetStartState> {
  GetStartCubit() : super(GetStartInitialState());

  static GetStartCubit get(BuildContext context) => BlocProvider.of(context);

  final _repo          = GetStartRepo();
  final nameController = TextEditingController();
  GoogleMapController? mapController;
  LatLng selectedLocation = const LatLng(30.0444, 31.2357);
  String cityName = "Cairo";

  Future<void> getCurrentLocation() async {
    try {
      final pos = await _determinePosition();
      await _updateLocation(LatLng(pos.latitude, pos.longitude));
    } catch (e) {
      emit(GetStartErrorState(e.toString()));
    }
  }

  void onLocationChanged(LatLng location) => _updateLocation(location);

  Future<void> _updateLocation(LatLng location) async {
    selectedLocation = location;

    mapController?.animateCamera(
      CameraUpdate.newLatLngZoom(location, 15),
    );

    if (kIsWeb) {
      cityName = "Cairo (Web Default)";
      emit(GetStartLocationChangedState());
      return;
    }

    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        location.latitude,
        location.longitude,
      );
      if (placemarks.isNotEmpty) {
        cityName = placemarks[0].locality ??
            placemarks[0].administrativeArea ??
            "Cairo";
      }
    } catch (e) {
      debugPrint("Geocoding error: $e");
    }

    emit(GetStartLocationChangedState());
  }

  Future<void> submitUserData() async {
    final name = nameController.text.trim();
    if (name.isEmpty) {
      emit(GetStartErrorState('Please enter your name'));
      return;
    }
    emit(GetStartLoadingState());
    try {
      await _repo.saveUserData(UserModel(
        name: name,
        latitude: selectedLocation.latitude,
        longitude: selectedLocation.longitude,
      ));
      emit(GetStartSuccessState('Success'));
    } catch (_) {
      emit(GetStartErrorState('Failed to save data. Please try again.'));
    }
  }

  Future<Position> _determinePosition() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw 'Location services are disabled.';
    }
    var perm = await Geolocator.checkPermission();
    if (perm == LocationPermission.denied) {
      perm = await Geolocator.requestPermission();
    }
    if (perm == LocationPermission.denied ||
        perm == LocationPermission.deniedForever) {
      throw 'Location permission denied.';
    }
    return Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }

  @override
  Future<void> close() {
    nameController.dispose();
    mapController?.dispose();
    return super.close();
  }
}