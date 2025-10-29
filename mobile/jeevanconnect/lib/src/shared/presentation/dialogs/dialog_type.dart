import 'package:flutter/material.dart';

import '../../../config/presentation/app_palette.dart';

enum DialogType {
  info(AppPalette.blue, Icons.info_outline),
  alert(AppPalette.red, Icons.error_outline),
  error(AppPalette.red, Icons.error_outline_outlined),
  help(AppPalette.blue, Icons.help_outline),
  success(AppPalette.green, Icons.check_circle_outline);

  final Color color;
  final IconData icon;
  const DialogType(this.color, this.icon);
}
