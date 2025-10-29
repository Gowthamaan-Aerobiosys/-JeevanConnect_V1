import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_form_bloc/flutter_form_bloc.dart';

import '../../../config/presentation/app_palette.dart';
import '../../../config/presentation/whitespace.dart';
import '../../../routing/routes.dart';
import '../../../shared/presentation/dialogs/dialogs.dart';
import '../../../shared/presentation/form_elements/form_text_field.dart';
import '../../../shared/presentation/widgets/button.dart';
import '../domain/ip_config_form.dart';

class IpForm extends StatelessWidget {
  const IpForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: BlocProvider(
        create: (BuildContext context) => IpAddressFormBloc(),
        child: Builder(
          builder: (BuildContext context) {
            final registerIpForm = BlocProvider.of<IpAddressFormBloc>(context);

            return FormBlocListener<IpAddressFormBloc, String, String>(
              onSubmitting: (context, state) {},
              onSuccess: (context, state) {
                final response = jsonDecode(state.successResponse!);
                simpleDialog(context,
                        type: DialogType.success,
                        title: response['title'],
                        content: response['content'],
                        buttonName: "Close")
                    .then((_) => context.pushReplacement(Routes.boot));
              },
              onFailure: (context, state) {
                final response = jsonDecode(state.failureResponse!);
                simpleDialog(context,
                    type: DialogType.error,
                    title: response['title'],
                    content: response['content'],
                    buttonName: "Close");
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  WhiteSpace.sy16,
                  Text(
                    "Register Domain",
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium!
                        .copyWith(fontWeight: FontWeight.w700),
                  ),
                  WhiteSpace.sy16,
                  Padding(
                    padding: WhiteSpace.px30,
                    child: FormTextField(
                        textFieldBloc: registerIpForm.ipAddress,
                        label: "IPv4 Address",
                        maxLines: 1,
                        textInputAction: TextInputAction.done,
                        icon: Icons.location_searching_outlined),
                  ),
                  WhiteSpace.sy16,
                  Button(
                    buttonPadding: WhiteSpace.p10,
                    onPressed: () {
                      registerIpForm.ipAddress.validate();
                      if (registerIpForm.state.isValid()) {
                        registerIpForm.submit();
                      }
                    },
                    backgroundColor: AppPalette.primary,
                    child: Text(
                      "Register",
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall!
                          .copyWith(
                              color: AppPalette.white,
                              fontWeight: FontWeight.w500),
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
}
