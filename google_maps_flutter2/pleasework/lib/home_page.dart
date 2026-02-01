import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:pleasework/fake_data_provider.dart';

const LatLng currentLocation = LatLng(40.79282027130716, -96.6637307876239);

class HomePage extends StatefulWidget {
  HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  late GoogleMapController _mapController;
  Map<String, Marker> _markers = {};

  final fakeDataProvider = FakeDataProvider();
  LatLng? lastLocation;

  @override
  void initState() {
    super.initState();

    fakeDataProvider.userStream.listen((location) {
      if (lastLocation != null) {
        animateMarker('user1', lastLocation!, location,
            'https://afzalali15.github.io/images/marvin.png');
      } else {
        //just add marker to this location
        addMarker('user1', location,
            'https://afzalali15.github.io/images/marvin.png');
      }
      lastLocation = location;
    });
  }

  animateMarker(
      String id, LatLng lastLocation, LatLng newLocation, String url) {
    _animationController =
        AnimationController(duration: const Duration(seconds: 2), vsync: this,
      );
  
  _animation = Tween<double>(begin: 0, end: 1).animate(_animationController);
  ..addListener(() {
    var val = _animation.value;
    var lat = val * newLocation.latitude + (1-val) * lastLocation;
    var lng = val * newLocation.longitude + (1-val) * lastLocation;
    var iLocation = LatLng(lat, lng);
    addMarker(id, iLocation, url);

  });
  _animationController.forward();
  } 

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GoogleMap(
        initialCameraPosition: const CameraPosition(
          target: currentLocation,
          zoom: 14,
        ),
        
      ),
    );
  }

  addMarker(String id, LatLng location) async {
    var markerIcon = BitmapDescriptor.fromAssetImage(
      const ImageConfiguration(),
      'assets/truck-fast-outline.png',
    );

    var url =
        'https://gratisography.com/wp-content/uploads/2023/02/gratisography-colorful-kittenfree-stock-photo-800x525.jpg';

    var bytes = (await NetworkAssetBundle(Uri.parse(url)).load(url))
        .buffer
        .asUint8List();

    var marker = Marker(
      markerId: MarkerId(id),
      position: location,
      infoWindow: const InfoWindow(
        title: 'Title of Place',
        snippet: 'Some description of place',
      ),
      icon: BitmapDescriptor.fromBytes(bytes),
    );
    _markers[id] = marker;
    setState(() {});
  }
}
