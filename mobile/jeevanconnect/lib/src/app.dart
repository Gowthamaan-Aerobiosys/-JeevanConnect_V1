import 'package:flutter/material.dart';

import 'config/presentation/app_theme.dart';
import 'routing/config.dart';

class JeevanConnect extends StatelessWidget {
  const JeevanConnect({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppThemeData().theme,
        title: 'JeevanConnect',
        restorationScopeId: "jeevanConnect",
        onGenerateRoute: RoutesConfig().onGenerateRoute,
        initialRoute: "ipform",
      ),
    );
  }
}
