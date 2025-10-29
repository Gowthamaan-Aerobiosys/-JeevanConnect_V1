import 'dart:async';

import 'package:flutter/material.dart';

import '../../../config/presentation/app_palette.dart';
import '../../../config/presentation/whitespace.dart';
import '../../../routing/routes.dart';
import '../../../shared/presentation/widgets/app_logo.dart';
import '../../../shared/presentation/widgets/linear_progress_bar.dart';
import '../../authentication/authentication.dart';
import '../data/boot_loader.dart';
import '../domain/boot_ui_controllers.dart';

class BootScreen extends StatefulWidget {
  const BootScreen({super.key});

  @override
  State<BootScreen> createState() => _BootScreenState();
}

class _BootScreenState extends State<BootScreen> {
  StreamSubscription? subscription;

  _nextScreenLoader() {
    subscription =
        BootUIControllers().progressController.stream.listen((event) {
      if (event == 1) {
        subscription?.cancel();
        if (AuthenticationRepository().isUserSignedIn) {
          context.pushReplacement(Routes.home);
        } else {
          context.pushReplacement(Routes.opening);
        }
      }
    });
  }

  @override
  void initState() {
    super.initState();
    BootUIControllers().init();
    _nextScreenLoader();
    Bootloader().init();
  }

  @override
  void dispose() {
    BootUIControllers().dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppPalette.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const AppLogo(height: 120, color: "white"),
            WhiteSpace.sy16,
            Text(
              "Jeevan Connect",
              style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                  fontWeight: FontWeight.w700, color: AppPalette.white),
            ),
            WhiteSpace.sy64,
            LinearProgressBar(
              progressController: BootUIControllers().progressController,
            ),
          ],
        ),
      ),
    );
  }
}
