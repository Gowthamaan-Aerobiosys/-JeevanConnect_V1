import 'package:flutter/material.dart';

import '../../../config/presentation/app_palette.dart';
import '../../../config/presentation/decoration.dart';
import '../../../config/presentation/whitespace.dart';

class Button extends StatelessWidget {
  const Button(
      {super.key,
      this.shape = WidgetDecoration.roundedEdge15,
      this.hoverColor,
      this.buttonPadding,
      this.backgroundColor = AppPalette.primary,
      this.padding,
      this.toolTip = "",
      this.waitDuration = const Duration(seconds: 1),
      this.minWidth,
      this.onPressed,
      required this.child,
      this.highlightColor,
      this.onLongPress});

  final ShapeBorder? shape;
  final Color? hoverColor;
  final Color? backgroundColor;
  final EdgeInsets? buttonPadding;
  final EdgeInsets? padding;
  final VoidCallback? onPressed;
  final VoidCallback? onLongPress;
  final double? minWidth;
  final String toolTip;
  final Duration waitDuration;
  final Widget child;
  final Color? highlightColor;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: toolTip,
      waitDuration: waitDuration,
      child: MaterialButton(
        onPressed: onPressed,
        minWidth: minWidth,
        shape: shape,
        padding: padding,
        color: backgroundColor,
        highlightColor: highlightColor,
        splashColor: highlightColor,
        hoverColor: hoverColor,
        elevation: 0.0,
        onLongPress: onLongPress,
        child: Padding(
          padding: buttonPadding ?? WhiteSpace.py5,
          child: child,
        ),
      ),
    );
  }
}
