import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'home_page.dart';

class FakeDataProvider {
  final userSC = StreamController<LatLng>();
  Stream<LatLng> get userStream => userSC.stream;
  StreamSink<LatLng> get userSink => userSC.sink;

  var userLocation = currentLocation;

  FakeDataProvider() {
    userSink.add(userLocation);
    Timer.periodic(const Duration(seconds: 2), (t) {userLocation = userLocation.moveUp();
    });
    }

  extension ExtensionLatLng on LatLng{
    moveUp(){
      return LatLng(latitude + 0.001, longitude +0.001);
  }

  }

}