import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mymind/app/providers.dart';
import 'package:mymind/app/router.dart';
import 'package:mymind/core/design/themes.dart';

class MymindApp extends ConsumerWidget {
  const MymindApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeModeProvider);
    ref.listen(themeModeProvider, (_, next) {
      unawaited(persistThemeMode(next));
    });

    return MaterialApp.router(
      title: 'mymind',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: mode,
      routerConfig: ref.watch(routerProvider),
      debugShowCheckedModeBanner: false,
    );
  }
}
