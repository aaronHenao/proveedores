import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:proveedores/database/app_database.dart';
import 'package:proveedores/firebase_options.dart';
import 'package:proveedores/screens/home_screen.dart';
import 'package:proveedores/services/remote_service.dart';
import 'package:proveedores/services/sync_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  if (kIsWeb) {
    await Firebase.initializeApp(
      options: FirebaseOptions(
        apiKey: DefaultFirebaseOptions.currentPlatform.apiKey,
        appId: DefaultFirebaseOptions.currentPlatform.appId,
        messagingSenderId: DefaultFirebaseOptions.currentPlatform.messagingSenderId,
        projectId: DefaultFirebaseOptions.currentPlatform.projectId,
      ),
    );
  } else {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  }

  final db = AppDatabase();
  final remote = RemoteService();
  final sync = SyncService(localDb: db, remoteService: remote);

  runApp(MyApp(db: db, sync: sync));
}

class MyApp extends StatelessWidget {
  final AppDatabase db;
  final SyncService sync;
  const MyApp({super.key, required this.db, required this.sync});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gestión Proveedores',
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: HomeScreen(db: db, syncService: sync),
    );
  }
}