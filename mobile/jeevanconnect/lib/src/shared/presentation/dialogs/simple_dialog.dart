import 'package:flutter/material.dart';

import '../../../config/presentation/app_palette.dart';
import '../../../config/presentation/whitespace.dart';
import '../widgets/button.dart';
import 'dialog_type.dart';

Future simpleDialog(BuildContext context,
    {required String title,
    required String content,
    required String buttonName,
    DialogType type = DialogType.info}) {
  return showGeneralDialog(
      context: context,
      pageBuilder: (context, _, __) {
        return Align(
          alignment: Alignment.center,
          child: Card(
            color: AppPalette.greyS2,
            child: SizedBox(
              height: 210,
              width: 300,
              child: Column(
                children: [
                  WhiteSpace.sy16,
                  Icon(type.icon, size: 40, color: type.color),
                  WhiteSpace.sy8,
                  Text(
                    title,
                    style: Theme.of(context).textTheme.labelLarge!.copyWith(
                        color: AppPalette.black, fontWeight: FontWeight.bold),
                  ),
                  WhiteSpace.sy8,
                  Padding(
                    padding: WhiteSpace.px10,
                    child: Text(
                      content,
                      textAlign: TextAlign.center,
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium!
                          .copyWith(color: AppPalette.black),
                    ),
                  ),
                  WhiteSpace.spacer,
                  const Divider(thickness: 0.2, color: AppPalette.grey),
                  Button(
                    buttonPadding: WhiteSpace.py5,
                    backgroundColor: AppPalette.transparent,
                    highlightColor: AppPalette.greyS2,
                    hoverColor: null,
                    onPressed: () {
                      Navigator.of(context).pop(true);
                    },
                    child: SizedBox(
                      width: double.infinity,
                      child: Center(
                        child: Text(
                          buttonName,
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium!
                              .copyWith(
                                  color: AppPalette.grey,
                                  fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      });
}
