import 'package:btth1/app/app.dart';
import 'package:btth1/app/injection/injection_container.dart';
import 'package:flutter/material.dart';

void main() {
  initInjection();
  runApp(const JobspotApp());
}
