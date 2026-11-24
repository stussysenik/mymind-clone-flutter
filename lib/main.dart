import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mymind/app/app.dart';
import 'package:mymind/app/providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final theme = await loadThemeMode();

  runApp(ProviderScope(
    overrides: [themeModeProvider.overrideWith((ref) => theme)],
    child: const MymindApp(),
  ));
}
