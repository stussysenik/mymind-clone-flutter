import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mymind/features/detail/card_detail_screen.dart';
import 'package:mymind/features/library/library_screen.dart';

final routerProvider = Provider<GoRouter>((ref) => GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const LibraryScreen(),
        ),
        GoRoute(
          path: '/card/:id',
          builder: (context, state) => CardDetailScreen(
            cardId: state.pathParameters['id']!,
          ),
        ),
      ],
    ));
