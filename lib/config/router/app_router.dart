import 'package:go_router/go_router.dart';
import '../../presentation/screens/screens.dart';


final  appRouter = GoRouter(
  initialLocation: '/',
  routes: [

    GoRoute(
      path: '/',
      builder: ( context,  state) =>   HomeScreen()
    ),

    GoRoute(
      path: '/temperature',
      builder: ( context,  state) =>   TemperatureScreen()
    ),

    GoRoute(
      path: '/wind',
      builder: ( context,  state) =>   WindsScreen()
    ),

    GoRoute(
      path: '/time_days',
      builder: ( context,  state) =>   TimeDaysScreen()
    ),

    GoRoute(
      path: '/humidity',
      builder: ( context,  state) =>   HumidityScreen()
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