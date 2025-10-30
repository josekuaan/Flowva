import 'package:flowva/session/session_manager.dart';
import 'package:flowva/utility/app_injector.dart' as di;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'features/app.dart';
import 'features/onbaording/data/bloc/auth_cubit.dart';

void main()async {


  WidgetsFlutterBinding.ensureInitialized();
  // try {
  //   await dotenv.load(fileName: ".env"); // Load environment variables
  //   print('initialized');
  // } catch (e) {
  //   throw Exception('Error loading .env file: $e'); // Print error if any
  // }
  await Supabase.initialize(
    url: "https://kjdgnwokoxaxwfpvpyru.supabase.co",
    anonKey: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImtqZGdud29rb3hheHdmcHZweXJ1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3MzUxMzc1MTEsImV4cCI6MjA1MDcxMzUxMX0.RKVdjI7ZAbmKCFGwGyWqFweyqVBp4mQly6OtphHknqg",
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
      home: BlocProvider(
          create: (_) => AuthCubit(),
        child: const App()
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}


