import 'package:flutter/material.dart';

import '../../../config/presentation/app_palette.dart';
import '../../../config/presentation/whitespace.dart';
import '../../../shared/presentation/widgets/app_logo.dart';
import 'signup_form.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: <Widget>[
            WhiteSpace.sy32,
            const AppLogo(height: 120),
            WhiteSpace.sy16,
            Text(
              "Jeevan Connect",
              style: Theme.of(context)
                  .textTheme
                  .headlineLarge!
                  .copyWith(fontWeight: FontWeight.w500),
            ),
            WhiteSpace.sy32,
            Text(
              "Create Jeevan account",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.labelLarge!.copyWith(
                  fontWeight: FontWeight.w500, color: AppPalette.grey),
            ),
            WhiteSpace.sy16,
            const Expanded(child: SignupForm()),
            Text(
              "Copyright ©️ 2024 Aerobiosys Innovations",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  fontWeight: FontWeight.w500, color: AppPalette.grey),
            ),
            WhiteSpace.sy8,
          ],
        ),
      ),
    );
  }
}
