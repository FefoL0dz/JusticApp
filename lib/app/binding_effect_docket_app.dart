import 'package:flutter/material.dart';
import 'package:justic_app/screens/side_menu_home.dart';

import 'constants.dart';

class BindingEffectDocketApp extends StatelessWidget {
  const BindingEffectDocketApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Binding Effect Docket App',
      theme: ThemeData(
        scaffoldBackgroundColor: kBackgroundColor,
        colorScheme: ColorScheme.fromSeed(seedColor: kPrimaryColor),
        textSelectionTheme: TextSelectionThemeData(
          cursorColor: Colors.grey.shade700,
        ),
        textTheme: Theme.of(context).textTheme.apply(bodyColor: kTextColor),
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const SideMenuHomeScreen(),
    );
  }
}
