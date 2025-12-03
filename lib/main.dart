import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_dynamic_links/firebase_dynamic_links.dart';
import 'package:flowva/session/session_manager.dart';
import 'package:flowva/utility/app_injector.dart' as di;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'features/app.dart';
import 'package:firebase_dynamic_links/firebase_dynamic_links.dart';
import 'features/onbaording/data/bloc/user_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // try {
  //   await dotenv.load(fileName: ".env"); // Load environment variables
  //   print('initialized');
  // } catch (e) {
  //   throw Exception('Error loading .env file: $e'); // Print error if any
  // }

  await Supabase.initialize(
    // url: "https://kjdgnwokoxaxwfpvpyru.supabase.co",
    url: "https://urdebuxbzqiwqgyzrrmy.supabase.co",
    anonKey: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InVyZGVidXhienFpd3FneXpycm15Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjA0NDgzMzEsImV4cCI6MjA3NjAyNDMzMX0.sX0a4xtEfHAHeSSCReY-9JUGrHxZwYLe0nYKsbTdRpE",
  );


  await SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitDown, DeviceOrientation.portraitUp]);
  await di.init();
  await SessionManager().init();
  runApp( MyApp());
}

class MyApp extends StatefulWidget {
   MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
   final _navigatorKey = GlobalKey<NavigatorState>();

   StreamSubscription<Uri>? _linkSubscription;

   @override
   void initState() {
     super.initState();

     initDeepLinks();
   }

   @override
   void dispose() {
     _linkSubscription?.cancel();

     super.dispose();
   }

   Future<void> initDeepLinks() async {
     // Handle links
     _linkSubscription = AppLinks().uriLinkStream.listen((uri) {
       debugPrint('onAppLink: $uri');
       openAppLink(uri);
     });
   }

   void openAppLink(Uri uri) {
     _navigatorKey.currentState?.pushNamed(uri.fragment);
   }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // routerConfig: _router,
      navigatorKey: _navigatorKey,
      title: 'Flowva',
      theme: ThemeData(

      ),

      initialRoute: "/",
      onGenerateRoute: (RouteSettings settings) {
        Widget routeWidget = App();

        // Mimic web routing
        final routeName = settings.name;

        return MaterialPageRoute(
          builder: (context) => routeWidget,
          settings: settings,
          fullscreenDialog: true,
        );
      },
      debugShowCheckedModeBanner: false,
    );
  }

  final GoRouter _router = GoRouter(
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        builder: (BuildContext context, GoRouterState state) {
          return MultiBlocProvider(
              providers: [

                BlocProvider.value(value:UserCubit())
              ],
              child: const App()
          );
        },
      ),
    ],
  );
}


