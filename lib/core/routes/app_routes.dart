import 'package:go_router/go_router.dart';
import 'package:nutriflex/data/model/images_description_model.dart';
import 'package:nutriflex/pages/cart_page.dart';
import 'package:nutriflex/pages/homepage.dart';
import 'package:nutriflex/pages/setting_page.dart';

class AppRoutes {
  static final GoRouter approuter = GoRouter(
    initialLocation: '/home',
    routes: [
      GoRoute(path: '/home', builder: (context, state) => const Homepage()),
      GoRoute(
        path: '/setting',
        builder: (context, state) => const SettingPage(),
      ),
      GoRoute(
        path: '/cart',
        builder: (context, state) {
          final item = state.extra as ImagesDescriptionModel;
          return CartPage(x: item);
        },
      ),
    ],
  );
}
