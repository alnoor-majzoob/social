import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:social_app/service_locator.dart';
import 'package:social_app/social_app.dart';

void main() async {
  await initDependencies();
  runApp(DevicePreview(builder: (context) {
    return const SocialApp();
  },),);
}
