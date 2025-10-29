import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../../config/presentation/app_palette.dart';
import '../../../config/presentation/decoration.dart';
import '../../../config/presentation/whitespace.dart';
import '../../../routing/routes.dart';
import '../../../shared/presentation/widgets/app_logo.dart';
import '../../../shared/presentation/widgets/button.dart';

class OpeningScreen extends StatelessWidget {
  const OpeningScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: WhiteSpace.px30,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.center,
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
              WhiteSpace.sy16,
              Text(
                "Jeevan Connect app is a powerful tool to manage ventilators easily in one place",
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelSmall!.copyWith(
                    fontWeight: FontWeight.w500, color: AppPalette.grey),
              ),
              WhiteSpace.spacer,
              Button(
                buttonPadding: WhiteSpace.py15,
                hoverColor: null,
                onPressed: () {
                  context.push(Routes.signup);
                },
                child: SizedBox(
                  width: double.infinity,
                  child: Center(
                    child: Text(
                      "Sign up",
                      style: Theme.of(context).textTheme.labelLarge!.copyWith(
                          color: AppPalette.white, fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
              ),
              WhiteSpace.sy16,
              Button(
                buttonPadding: WhiteSpace.py15,
                shape: const RoundedRectangleBorder(
                  borderRadius: WidgetDecoration.borderRadius15,
                  side: BorderSide(
                    color: AppPalette.primary,
                    width: 1,
                  ),
                ),
                backgroundColor: null,
                hoverColor: null,
                onPressed: () {
                  context.push(Routes.login);
                },
                child: SizedBox(
                  width: double.infinity,
                  child: Center(
                    child: Text(
                      "Login",
                      style: Theme.of(context).textTheme.labelLarge!.copyWith(
                          color: AppPalette.primary,
                          fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
              ),
              WhiteSpace.spacer,
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      fontWeight: FontWeight.w500, color: AppPalette.grey),
                  children: [
                    const TextSpan(text: 'By continuing you accept our '),
                    TextSpan(
                      text: 'Terms of service',
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          fontWeight: FontWeight.w500,
                          color: AppPalette.primary,
                          decoration: TextDecoration.underline),
                      recognizer: TapGestureRecognizer()..onTap = () {},
                    ),
                    const TextSpan(text: ' and '),
                    TextSpan(
                      text: 'Privacy Policy',
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          fontWeight: FontWeight.w500,
                          color: AppPalette.primary,
                          decoration: TextDecoration.underline),
                      recognizer: TapGestureRecognizer()..onTap = () {},
                    ),
                  ],
                ),
              ),
              WhiteSpace.sy64,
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
