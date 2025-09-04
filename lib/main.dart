import 'dart:io';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';

import 'package:contados_logistica/pages/loading_page.dart';
import 'package:contados_logistica/provider/pickings_provider.dart';

void main() async {
  HttpOverrides.global = MyHttpOverrides();
  WidgetsFlutterBinding.ensureInitialized();
  final document = await getApplicationDocumentsDirectory();
  
  Hive.init(document.path);
  if (!Hive.isBoxOpen('user')) {
    await Hive.openBox<String>('user');
    await Hive.openBox<List<String>>('pickings');
    await Hive.openBox<List<String>>('picksReenv');
    await Hive.openBox<List<String>>('detalles');
    await Hive.openBox<List<String>>('vouchers');
    await Hive.openBox<List<String>>('vouchPend');
  }

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown
  ]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<PickingsProvider>(create: (_) => PickingsProvider()),
        StreamProvider<InternetConnectionStatus>(
          create: (_)  {
            return InternetConnectionChecker().onStatusChange;
          },
          initialData: InternetConnectionStatus.disconnected
        ),
      ],
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: LoadingPage(),
      ),
    );
  }
}

///THIS IS A CERTIFICATION FOR THE APP TO WORK ON OLD DEVICES
class MyHttpOverrides extends HttpOverrides{
  @override
  HttpClient createHttpClient(SecurityContext ? context){
    return super.createHttpClient(context )
    ..badCertificateCallback = (
      X509Certificate cert, String host, int port
    )=> true;
  }
}








