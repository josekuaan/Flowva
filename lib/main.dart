import 'package:flowva/session/session_manager.dart';
import 'package:flowva/utility/app_injector.dart' as di;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'features/app.dart';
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
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flowva',
      theme: ThemeData(

      ),
      home: MultiBlocProvider(
        providers: [

          BlocProvider.value(value:UserCubit())
        ],
        child: const App()
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}


