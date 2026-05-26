import 'package:go_router/go_router.dart';
import '../../presentation/screens/screens.dart';


final  appRouter = GoRouter(
  initialLocation: '/',
  routes: [

    GoRoute(
      path: '/',
      name: HomeScreen.name,
      builder: ( context,  state) => HomeScreen()
    ),

    GoRoute(
      path: '/humidity',
      name: HumidityScreen.name,
      builder: ( context,  state) => HumidityScreen()
    ),

    GoRoute(
      path: '/saved_location',
      name: SavedLocationScreen.name,
      builder: ( context,  state) => SavedLocationScreen()
    ),

    GoRoute(
      path: '/search',
      name: SearchLocationScreen.name,
      builder: ( context,  state) => SearchLocationScreen()
    ),

    GoRoute(
      path: '/temperature',
      name: TemperatureScreen.name,
      builder: ( context,  state) => TemperatureScreen()
    ),

    GoRoute(
      path: '/time_days/:dayIndex',
      name: TimeDaysScreen.name,
      builder: ( context,  state) => TimeDaysScreen(
        dayIndex: int.parse(state.pathParameters['dayIndex']!),
      ),
    ),

    GoRoute(
      path: '/wind',
      name: WindsScreen.name,
      builder: ( context,  state) => WindsScreen()
    ),

    GoRoute(
      path: '/settings_screen',
      name: SettingsScreen.name,
      builder: ( context,  state) => SettingsScreen()
    ),

    GoRoute(
      path: '/app_tutorial_screen',
      name: AppTutorialScreen.name,
      builder: ( context,  state) => AppTutorialScreen()
    ),

    GoRoute(
      path: '/theme_changer_screen',
      name: ThemeChangerScreen.name,
      builder: ( context,  state) => ThemeChangerScreen()
    ),



  ],
);

/*
final GoRouter AppRouter = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const HomeScreen();
      },
      routes: <RouteBase>[
        GoRoute(
          path: 'details',
          builder: (BuildContext context, GoRouterState state) {
            return const DetailsScreen();
          },
        ),
      ],
    ),
  ],
);
*/