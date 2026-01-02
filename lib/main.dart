import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wi_cash/app.dart';
import 'package:wi_cash/core/core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  AppContext.initCurrent();
  await SystemUIHelper.initializeSystemUI();
  runApp(ProviderScope(child: const MyApp()));
}
