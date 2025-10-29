import 'dart:developer';

import 'package:flutter/material.dart';

typedef OnCodeEnteredCompletion = void Function(String value);
typedef OnCodeChanged = void Function(String value);

// ignore: must_be_immutable
class OtpTextField extends StatefulWidget {
  final bool showCursor;
  final int numberOfFields;
  final double fieldWidth;
  final double? fieldHeight;
  final Alignment? alignment;
  final Color enabledBorderColor;
  final Color focusedBorderColor;
  final Color disabledBorderColor;
  final Color? cursorColor;
  final TextStyle? textStyle;
  final OnCodeEnteredCompletion? onSubmit;
  final OnCodeEnteredCompletion? onCodeChanged;
  final bool enabled;
  final InputDecoration? decoration;
  final EdgeInsetsGeometry? contentPadding;

  const OtpTextField({
    super.key,
    this.showCursor = true,
    this.numberOfFields = 4,
    this.fieldWidth = 40.0,
    this.fieldHeight,
    this.alignment,
    this.textStyle,
    this.cursorColor,
    this.disabledBorderColor = const Color(0xFFE7E7E7),
    this.enabledBorderColor = const Color(0xFFE7E7E7),
    this.focusedBorderColor = const Color(0xFF4F44FF),
    this.onSubmit,
    this.enabled = true,
    this.decoration,
    this.onCodeChanged,
    this.contentPadding,
  }) : assert(numberOfFields > 0);

  @override
  OtpTextFieldState createState() => OtpTextFieldState();
}

class OtpTextFieldState extends State<OtpTextField> {
  late List<String?> _verificationCode;
  late List<FocusNode> _focusNodes;
  late List<TextEditingController> _textControllers;
  late List<Widget> _textFields;

  @override
  void initState() {
    super.initState();
    _verificationCode = List<String?>.filled(widget.numberOfFields, null);
    _focusNodes = List.generate(
        widget.numberOfFields, (int i) => FocusNode(debugLabel: "OTP_FN:$i"));
    _textControllers = List.generate(
        widget.numberOfFields, (int i) => TextEditingController());
    _textFields = List.generate(
        widget.numberOfFields, (int i) => _buildTextField(index: i));
  }

  @override
  void dispose() {
    super.dispose();
    for (var controller in _textControllers) {
      controller.dispose();
    }
  }

  @override
  Widget build(BuildContext context) {
    // Listens for backspace key event when textfield is empty. Moves to previous node if possible.
    return KeyboardListener(
      focusNode: FocusNode(),
      onKeyEvent: (value) {
        if (value.logicalKey.keyLabel == 'Backspace') {
          changeFocusToPreviousNodeWhenTapBackspace();
        }
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: _textFields,
      ),
    );
  }

  Widget _buildTextField({required int index}) {
    return Container(
      width: widget.fieldWidth,
      height: widget.fieldHeight,
      alignment: Alignment.center,
      margin: const EdgeInsets.only(right: 8),
      child: TextFormField(
        enableInteractiveSelection: false,
        showCursor: widget.showCursor,
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        style: widget.textStyle,
        cursorColor: widget.cursorColor,
        controller: _textControllers[index],
        focusNode: _focusNodes[index],
        enabled: widget.enabled,
        autofocus: true,
        decoration: InputDecoration(
          focusedBorder: underlineInputBorder(widget.focusedBorderColor),
          enabledBorder: underlineInputBorder(widget.enabledBorderColor),
          disabledBorder: underlineInputBorder(widget.disabledBorderColor),
          contentPadding: widget.contentPadding,
        ),
        onChanged: (String value) {
          final previousValue = _verificationCode[index];
          final code = value.length > 1 ? value.characters.last : value;
          _verificationCode[index] = code;
          _textControllers[index].text = code;
          onCodeChanged(verificationCode: code);
          if (code.isEmpty) {
            changeFocusToPreviousNodeWhenValueIsRemoved(
                value: code,
                indexOfTextField: index,
                previousValue: previousValue);
          } else {
            changeFocusToNextNodeWhenValueIsEntered(
              value: code,
              indexOfTextField: index,
            );
          }
          onSubmit(verificationCode: _verificationCode);
        },
      ),
    );
  }

  UnderlineInputBorder underlineInputBorder(Color color) {
    return UnderlineInputBorder(
      borderRadius: const BorderRadius.all(Radius.circular(2)),
      borderSide: BorderSide(
        color: color,
        width: 4,
      ),
    );
  }

  void changeFocusToNextNodeWhenValueIsEntered({
    required String value,
    required int indexOfTextField,
  }) {
    if (indexOfTextField + 1 != widget.numberOfFields) {
      //change focus to the next textField
      FocusScope.of(context).requestFocus(_focusNodes[indexOfTextField + 1]);
    } else {
      //if the textField in focus is the last textField, unFocus after text changed
      _focusNodes[indexOfTextField].unfocus();
    }
  }

  void changeFocusToPreviousNodeWhenValueIsRemoved({
    required String value,
    required String? previousValue,
    required int indexOfTextField,
  }) {
    if (value.isEmpty && previousValue != null) {
      _verificationCode[indexOfTextField] = null;
    } else if (value.isEmpty && previousValue == null) {
      if (indexOfTextField != 0) {
        _focusNodes[indexOfTextField].unfocus();
        _focusNodes[indexOfTextField - 1].requestFocus();
      }
    }
  }

  void changeFocusToPreviousNodeWhenTapBackspace() {
    try {
      final index = _focusNodes.indexWhere((element) => element.hasFocus);
      if (index > 0 && _verificationCode[index] == null) {
        _focusNodes[index].unfocus();
        _focusNodes[index - 1].requestFocus();
      }
    } catch (e) {
      log('Cannot focus on the previous field');
    }
  }

  void onSubmit({required List<String?> verificationCode}) {
    if (verificationCode.every((String? code) => code != null && code != '')) {
      if (widget.onSubmit != null) {
        widget.onSubmit!(verificationCode.join());
      }
    }
  }

  void onCodeChanged({required String verificationCode}) {
    if (widget.onCodeChanged != null) {
      widget.onCodeChanged!(verificationCode);
    }
  }
}
