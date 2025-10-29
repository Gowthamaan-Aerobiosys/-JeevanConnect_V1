import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_form_bloc/flutter_form_bloc.dart';

import '../../../routing/routes.dart';
import '../../../config/presentation/whitespace.dart';
import '../../../shared/presentation/dialogs/dialogs.dart';
import '../../../shared/presentation/form_elements/form_text_field.dart';
import '../../../shared/presentation/widgets/cupertino_loader.dart';
import '../domain/signup_form_bloc.dart';
import 'password_validation.dart';

class SignupForm extends StatefulWidget {
  const SignupForm({super.key});

  @override
  SignupFormState createState() => SignupFormState();
}

class SignupFormState extends State<SignupForm> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignupFormBloc(),
      child: Builder(
        builder: (context) {
          return FormBlocListener<SignupFormBloc, String, String>(
            onSubmitting: (context, state) {
              CupertinoLoader.show(context);
            },
            onSubmissionFailed: (context, state) {},
            onSuccess: (context, state) {
              CupertinoLoader.hide(context);
              if (state.stepCompleted == state.lastStep) {
                final response = jsonDecode(state.successResponse!);
                context.pushReplacement(Routes.otpVerification,
                    arguments: {"userData": response["data"]});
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
            child: StepperFormBlocBuilder<SignupFormBloc>(
              formBloc: context.read<SignupFormBloc>(),
              type: StepperType.horizontal,
              physics: const NeverScrollableScrollPhysics(),
              onStepTapped: (formBloc, step) {
                final currentStep = formBloc?.state.currentStep ?? 0;
                if (currentStep > step) {
                  formBloc?.updateCurrentStep(step);
                }
              },
              stepsBuilder: (formBloc) {
                return [
                  _personalDataStep(formBloc!),
                  _professionalDataStep(formBloc),
                  _passwordStep(formBloc),
                ];
              },
            ),
          );
        },
      ),
    );
  }

  FormBlocStep _personalDataStep(SignupFormBloc formbloc) {
    return FormBlocStep(
      title: const Text(''),
      content: Column(
        children: <Widget>[
          FormTextField(
              textFieldBloc: formbloc.firstName,
              label: "First Name",
              maxLines: 1,
              textInputAction: TextInputAction.next,
              icon: Icons.person),
          WhiteSpace.sy8,
          FormTextField(
              textFieldBloc: formbloc.lastName,
              label: "Last Name",
              maxLines: 1,
              textInputAction: TextInputAction.next,
              icon: Icons.person),
          WhiteSpace.sy8,
          FormTextField(
              textFieldBloc: formbloc.emailId,
              label: "Email",
              maxLines: 1,
              textInputAction: TextInputAction.done,
              icon: Icons.email_outlined),
        ],
      ),
    );
  }

  FormBlocStep _professionalDataStep(SignupFormBloc formbloc) {
    return FormBlocStep(
      title: const Text(''),
      content: Column(
        children: <Widget>[
          FormTextField(
              textFieldBloc: formbloc.registeredId,
              label: "Registered ID",
              icon: Icons.numbers_outlined),
        ],
      ),
    );
  }

  FormBlocStep _passwordStep(SignupFormBloc formbloc) {
    return FormBlocStep(
      title: const Text(''),
      content: PasswordWidget(formbloc: formbloc),
    );
  }
}
