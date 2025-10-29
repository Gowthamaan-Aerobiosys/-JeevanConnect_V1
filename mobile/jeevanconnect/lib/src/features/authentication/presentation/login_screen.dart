import 'package:flutter/material.dart';

import '../../../config/presentation/app_palette.dart';
import '../../../config/presentation/whitespace.dart';
import '../../../shared/presentation/widgets/app_logo.dart';
import 'login_form.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Center(
        child: Padding(
          padding: WhiteSpace.px30,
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
              WhiteSpace.spacer,
              Text(
                "Please login to use Jeevan services",
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelLarge!.copyWith(
                    fontWeight: FontWeight.w500, color: AppPalette.grey),
              ),
              WhiteSpace.sy16,
              const LoginForm(),
              WhiteSpace.spacer,
              WhiteSpace.spacer,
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
      ),
    );
  }
}
