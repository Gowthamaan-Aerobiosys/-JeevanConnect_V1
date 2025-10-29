import 'package:flutter/material.dart';
import 'package:flutter_form_bloc/flutter_form_bloc.dart';

import '../../../config/presentation/app_palette.dart';
import '../../../config/presentation/decoration.dart';
import '../../../config/presentation/whitespace.dart';

class PasswordWidget extends StatefulWidget {
  final dynamic formbloc;
  const PasswordWidget({super.key, required this.formbloc});

  @override
  State<PasswordWidget> createState() => _PasswordWidgetState();
}

class _PasswordWidgetState extends State<PasswordWidget> {
  String password = "";

  @override
  void initState() {
    super.initState();
    password = "";
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFieldBlocBuilder(
          textFieldBloc: widget.formbloc.password,
          textStyle: Theme.of(context).textTheme.labelLarge,
          textColor:
              WidgetStateProperty.resolveWith((states) => AppPalette.black),
          suffixButton: SuffixButton.obscureText,
          obscureTextTrueIcon:
              const Icon(Icons.visibility, color: AppPalette.black),
          obscureTextFalseIcon:
              const Icon(Icons.visibility_off, color: AppPalette.black),
          enableInteractiveSelection: false,
          decoration: InputDecoration(
            labelText: "Password",
            border: const OutlineInputBorder(
              borderSide: BorderSide(color: AppPalette.grey, width: 1.0),
              borderRadius: WidgetDecoration.borderRadius15,
            ),
            focusedBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: AppPalette.grey, width: 1.0),
              borderRadius: WidgetDecoration.borderRadius15,
            ),
            enabledBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: AppPalette.grey, width: 1.0),
              borderRadius: WidgetDecoration.borderRadius15,
            ),
            labelStyle: Theme.of(context)
                .textTheme
                .headlineSmall!
                .copyWith(fontWeight: FontWeight.w200, color: AppPalette.grey),
            prefixIcon:
                const Icon(Icons.password_outlined, color: AppPalette.grey),
          ),
          onChanged: (value) {
            password = value;
            setState(() {});
          },
        ),
        PasswordValidationWidget(password: password)
      ],
    );
  }
}

class PasswordValidationWidget extends StatefulWidget {
  final String password;
  const PasswordValidationWidget({super.key, required this.password});

  @override
  State<PasswordValidationWidget> createState() =>
      _PasswordValidationWidgetState();
}

class _PasswordValidationWidgetState extends State<PasswordValidationWidget> {
  // Regex patterns for each condition
  final RegExp lengthRegex = RegExp(r'^.{6,20}$');
  final RegExp uppercaseRegex = RegExp(r'[A-Z]');
  final RegExp lowercaseRegex = RegExp(r'[a-z]');
  final RegExp specialCharRegex = RegExp(r'[!@#$%^&*(),.?":{}|<>]');
  final RegExp numberRegex = RegExp(r'[0-9]');

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ValidationItem(
          text: 'Between 6 to 20 characters',
          isValid: lengthRegex.hasMatch(widget.password),
        ),
        ValidationItem(
          text: 'Minimum 1 uppercase letter',
          isValid: uppercaseRegex.hasMatch(widget.password),
        ),
        ValidationItem(
          text: 'Minimum 1 lowercase letter',
          isValid: lowercaseRegex.hasMatch(widget.password),
        ),
        ValidationItem(
          text: 'Minimum 1 special character',
          isValid: specialCharRegex.hasMatch(widget.password),
        ),
        ValidationItem(
          text: 'Minimum 1 number',
          isValid: numberRegex.hasMatch(widget.password),
        ),
      ],
    );
  }
}

class ValidationItem extends StatelessWidget {
  final String text;
  final bool isValid;

  const ValidationItem({
    super.key,
    required this.text,
    required this.isValid,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Icon(
            isValid ? Icons.check_circle : Icons.error,
            color: isValid ? AppPalette.green : AppPalette.red,
            size: 16,
          ),
          WhiteSpace.sx8,
          Text(
            text,
            style: Theme.of(context)
                .textTheme
                .labelSmall!
                .copyWith(color: AppPalette.grey),
          ),
        ],
      ),
    );
  }
}
