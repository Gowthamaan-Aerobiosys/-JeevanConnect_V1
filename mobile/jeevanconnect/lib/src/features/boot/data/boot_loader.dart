import '../../../config/data/database.dart';
import '../../authentication/authentication.dart';
import '../domain/boot_ui_controllers.dart';

class Bootloader {
  init() async {
    await Future.delayed(const Duration(seconds: 1), () {});
    BootUIControllers().progressController.sink.add(0.25);
    await Database().init();
    BootUIControllers().progressController.sink.add(0.5);
    await AuthenticationRepository().init();
    await Future.delayed(const Duration(milliseconds: 500), () {});
    BootUIControllers().progressController.sink.add(0.75);
    await Future.delayed(const Duration(seconds: 1), () {});
    BootUIControllers().progressController.sink.add(1);
    await Future.delayed(const Duration(milliseconds: 400), () {});
  }

  dispose() {}
}
