import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/bloc_observer/bloc_observer.dart';
import 'core/services/cache_service.dart';
import 'firebase_options.dart';
import 'fruit_hub_dash_app.dart';

void main() async
{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await CacheService().init();
  runApp(const FruitHubDashboard());
  Bloc.observer=MyBlocObserver();
}




