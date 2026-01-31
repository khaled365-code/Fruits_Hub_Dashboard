import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_hub_dashboard/core/router/app_router.dart';
import 'package:fruits_hub_dashboard/core/services/cache_service.dart';
import 'package:fruits_hub_dashboard/firebase_options.dart';

import 'core/bloc_observer/bloc_observer.dart';
import 'fruit_hub_dash_app.dart';

void main() async
{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await CacheService().init();
  runApp(const FruitHubDashboard());
  Bloc.observer=MyBlocObserver();
}




