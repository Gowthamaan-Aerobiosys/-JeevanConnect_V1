import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../../routing/routes.dart';
import '../../../config/presentation/app_palette.dart';
import '../../../config/presentation/whitespace.dart';
import '../../../shared/presentation/dialogs/dialogs.dart';
import '../../../shared/presentation/form_elements/otp_text_field.dart';
import '../../../shared/presentation/widgets/button.dart';
import '../../../shared/presentation/widgets/cupertino_loader.dart';
import '../data/authentication_repository.dart';

class VerificationCodeScreen extends StatefulWidget {
  final Map userData;
  const VerificationCodeScreen({super.key, required this.userData});

  @override
  State<VerificationCodeScreen> createState() => _VerificationCodeScreenState();
}

class _VerificationCodeScreenState extends State<VerificationCodeScreen> {
  String? _otp, _inputOtp;

  @override
  void initState() {
    super.initState();
    requestOtp();
  }

  _verifyOtp(otp) async {
    if (_otp == otp) {
      CupertinoLoader.show(context);
      final isUserCreated =
          await AuthenticationRepository().signup(userData: widget.userData);
      if (mounted) {
        CupertinoLoader.hide(context);
      }
      return isUserCreated;
    }
    return false;
  }

  void _resendOtp() {
    // Add your resend OTP logic here
  }

  requestOtp() async {
    _otp =
        await AuthenticationRepository().requestOtp(userData: widget.userData);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: WhiteSpace.px30,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            WhiteSpace.spacer,
            Text(
              'Verification Code',
              style: Theme.of(context)
                  .textTheme
                  .headlineLarge!
                  .copyWith(fontWeight: FontWeight.w700),
            ),
            WhiteSpace.sy16,
            Text(
              'Enter the One Time Password sent you to your registered Email',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.labelSmall!.copyWith(
                  fontWeight: FontWeight.w500, color: AppPalette.grey),
            ),
            WhiteSpace.sy64,
            OtpTextField(
              numberOfFields: 6,
              focusedBorderColor: AppPalette.grey,
              textStyle: Theme.of(context)
                  .textTheme
                  .headlineLarge!
                  .copyWith(fontWeight: FontWeight.w700),
              onCodeChanged: (String code) {},
              onSubmit: (String otp) {
                _inputOtp = otp;
              }, // end onSubmit
            ),
            WhiteSpace.sy64,
            Button(
              buttonPadding: WhiteSpace.py15,
              hoverColor: null,
              onPressed: () async {
                final status = await _verifyOtp(_inputOtp);
                if (status) {
                  context.pushReplacement(Routes.login);
                } else {
                  simpleDialog(context,
                      type: DialogType.error,
                      title: "Invalid OTP",
                      content: "Please check your Email Address for valid OTP",
                      buttonName: "Close");
                }
              },
              child: SizedBox(
                width: double.infinity,
                child: Center(
                  child: Text(
                    "Verify Account",
                    style: Theme.of(context).textTheme.labelLarge!.copyWith(
                        color: AppPalette.white, fontWeight: FontWeight.w500),
                  ),
                ),
              ),
            ),
            WhiteSpace.sy32,
            Align(
              alignment: Alignment.centerLeft,
              child: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: Theme.of(context).textTheme.labelMedium!.copyWith(
                      fontWeight: FontWeight.w500, color: AppPalette.black),
                  children: [
                    const TextSpan(text: 'Didn\'t get OTP? '),
                    TextSpan(
                      text: 'Resend OTP',
                      style: Theme.of(context).textTheme.labelMedium!.copyWith(
                          fontWeight: FontWeight.w500,
                          color: AppPalette.primary,
                          decoration: TextDecoration.underline),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () => _resendOtp,
                    ),
                  ],
                ),
              ),
            ),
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
    );
  }
}
