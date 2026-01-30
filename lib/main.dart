import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_hub_dashboard/core/router/app_router.dart';

import 'core/bloc_observer/bloc_observer.dart';
import 'fruit_hub_dash_app.dart';

void main()
{
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const FruitHubDashboard());
  Bloc.observer=MyBlocObserver();
}




