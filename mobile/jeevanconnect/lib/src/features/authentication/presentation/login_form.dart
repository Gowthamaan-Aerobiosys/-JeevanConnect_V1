import 'dart:convert';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'package:flutter_form_bloc/flutter_form_bloc.dart';

import '../../../shared/presentation/widgets/cupertino_loader.dart';
import '../domain/login_form_bloc.dart';
import '../../../config/presentation/app_palette.dart';
import '../../../config/presentation/whitespace.dart';
import '../../../routing/routes.dart';
import '../../../shared/presentation/dialogs/dialogs.dart'
    show DialogType, simpleDialog;
import '../../../shared/presentation/form_elements/form_text_field.dart';
import '../../../shared/presentation/widgets/button.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: BlocProvider(
        create: (context) => LoginFormBloc(),
        child: Builder(
          builder: (context) {
            final loginForm = BlocProvider.of<LoginFormBloc>(context);

            return FormBlocListener<LoginFormBloc, String, String>(
              onSubmitting: (context, state) {
                CupertinoLoader.show(context);
              },
              onSuccess: (context, state) {
                CupertinoLoader.hide(context);
                if (state.hasSuccessResponse) {
                  context.pushReplacement(Routes.home);
                }
              },
              onFailure: (context, state) {
                CupertinoLoader.hide(context);
                final response = jsonDecode(state.failureResponse!);
                simpleDialog(context,
                    type: DialogType.error,
                    title: response['title'],
                    content: response['content'],
                    buttonName: "Close");
              },
              child: Column(
                children: [
                  WhiteSpace.sy16,
                  FormTextField(
                      textFieldBloc: loginForm.emailId,
                      label: "Email",
                      maxLines: 1,
                      textInputAction: TextInputAction.next,
                      icon: Icons.email_outlined),
                  WhiteSpace.sy16,
                  FormTextField(
                    textFieldBloc: loginForm.password,
                    label: "Password",
                    icon: Icons.password_outlined,
                    maxLines: 1,
                    textInputAction: TextInputAction.done,
                    isPasswordField: true,
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Button(
                      onPressed: () {
                        context.push(Routes.forgotPassword);
                      },
                      backgroundColor: null,
                      hoverColor: null,
                      padding: WhiteSpace.p0,
                      child: Text(
                        "Forgot password?",
                        style: Theme.of(context)
                            .textTheme
                            .labelMedium!
                            .copyWith(fontVariations: [
                          const FontVariation("wght", 250)
                        ]),
                      ),
                    ),
                  ),
                  WhiteSpace.sy16,
                  Button(
                    buttonPadding: WhiteSpace.py15,
                    hoverColor: null,
                    onPressed: () {
                      _validateForm(loginForm);
                      if (loginForm.state.isValid()) {
                        loginForm.submit();
                      }
                    },
                    child: SizedBox(
                      width: double.infinity,
                      child: Center(
                        child: Text(
                          "Login",
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall!
                              .copyWith(
                                  color: AppPalette.white,
                                  fontWeight: FontWeight.w500),
                        ),
                      ),
                    ),
                  ),
                  WhiteSpace.sy16,
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: Theme.of(context).textTheme.labelMedium!.copyWith(
                          fontWeight: FontWeight.w500, color: AppPalette.black),
                      children: [
                        const TextSpan(text: 'Don\'t have an account? '),
                        TextSpan(
                          text: 'Sign up',
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium!
                              .copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: AppPalette.primary,
                                  decoration: TextDecoration.underline),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              context.push(Routes.signup);
                            },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  _validateForm(loginForm) {
    loginForm.emailId.validate();
    loginForm.password.validate();
  }
}
