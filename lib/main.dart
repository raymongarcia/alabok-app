import 'package:flutter/material.dart';
import 'package:flutter_redux/flutter_redux.dart';
import 'package:redux/redux.dart';

import 'app.dart';
import 'store/app_state.dart';
import 'store/reducers.dart';

void main() {
  final store = Store<AppState>(
    appReducer,
    initialState: AppState.initial(),
  );
  runApp(AlabokApp(store: store));
}

class AlabokApp extends StatelessWidget {
  const AlabokApp({super.key, required this.store});

  final Store<AppState> store;

  @override
  Widget build(BuildContext context) {
    return StoreProvider<AppState>(
      store: store,
      child: MaterialApp(
        title: 'Alabok',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.primary,
            primary: AppColors.primary,
            brightness: Brightness.light,
          ),
          useMaterial3: true,
        ),
        home: const AppRouter(),
      ),
    );
  }
}

class AppColors {
  AppColors._();
  static const Color primary = Color(0xFF0d4f6e);
  static const Color primaryLight = Color(0xFFe0f4f8);
  static const Color primaryDark = Color(0xFF0C3E5A);
  static const Color accent = Color(0xFFf97316);
}
