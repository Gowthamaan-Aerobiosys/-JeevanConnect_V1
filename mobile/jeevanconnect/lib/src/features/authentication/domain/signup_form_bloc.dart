import 'dart:convert';

import 'package:flutter_form_bloc/flutter_form_bloc.dart';

class SignupFormBloc extends FormBloc<String, String> {
  final firstName = TextFieldBloc(validators: [FieldBlocValidators.required]);
  final lastName = TextFieldBloc(validators: [FieldBlocValidators.required]);
  final emailId = TextFieldBloc(validators: [FieldBlocValidators.required]);

  final registeredId =
      TextFieldBloc(validators: [FieldBlocValidators.required]);

  final password = TextFieldBloc(validators: [
    FieldBlocValidators.required,
    FieldBlocValidators.passwordMin6Chars
  ]);

  Validator<String> _validateEmail() {
    final emailRegExp =
        RegExp(r'^[a-zA-Z\d_.+-]+@[a-zA-Z\d-]+\.[a-zA-Z\d-.]+$');
    return (String? email) {
      if (email == null || email.isEmpty || emailRegExp.hasMatch(email)) {
        return null;
      }
      return 'Invalid Email';
    };
  }

  Validator<String> _validatePassword() {
    final RegExp combinedRegex = RegExp(
        r'^(?=.*[A-Z])(?=.*[a-z])(?=.*[0-9])(?=.*[!@#$%^&*(),.?":{}|<>]).{6,20}$');

    return (String? password) {
      if (password == null ||
          password.isEmpty ||
          combinedRegex.hasMatch(password)) {
        return null;
      }
      return 'Invalid password format';
    };
  }

  SignupFormBloc() {
    addFieldBlocs(
      step: 0,
      fieldBlocs: [firstName, lastName, emailId],
    );
    addFieldBlocs(
      step: 1,
      fieldBlocs: [registeredId],
    );
    addFieldBlocs(
      step: 2,
      fieldBlocs: [password],
    );
    emailId.addValidators([_validateEmail()]);
    password.addValidators([_validatePassword()]);
  }

  Map _response = {};

  @override
  void onSubmitting() async {
    if (state.currentStep == 0) {
      await Future.delayed(const Duration(milliseconds: 500));
      emitSuccess();
    } else if (state.currentStep == 1) {
      emitSuccess();
    } else if (state.currentStep == 2) {
      try {
        final userData = {
          "email": emailId.value,
          "first_name": firstName.value,
          "last_name": lastName.value,
          "registration_number": registeredId.value,
          "password": password.value,
        };
        _response = {
          'title': 'Success',
          'content': 'User created successfully',
          'data': userData
        };
        emitSuccess(
            successResponse: jsonEncode(_response), canSubmitAgain: false);
      } catch (exception) {
        _response = {
          'title': (exception as dynamic).title,
          'content': (exception as dynamic).displayMessage,
        };
        emitFailure(failureResponse: jsonEncode(_response));
      }
    }
  }
}
