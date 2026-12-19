import 'package:flutter/material.dart';
import 'app.dart';
import 'services/session_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SessionService.initialize();

  runApp(const AgriNovaApp());
}