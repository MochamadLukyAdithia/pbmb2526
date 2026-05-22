import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:praktikum4/main.dart';
import 'package:praktikum4/pages/preview_camera.dart';

class MainCamera extends StatefulWidget {
  final List<CameraDescription> cameras;

  const MainCamera({ Key? key, required this.cameras }) : super(key: key);

  @override
  _MainCameraState createState() => _MainCameraState();
}

class _MainCameraState extends State<MainCamera> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: IconButton(onPressed:
       () => Navigator.push(context, 
       MaterialPageRoute(builder: (_) => PreviewCamera(cameras: cameras))
      ), icon: Icon(Icons.camera_alt)),
    );
  }
}