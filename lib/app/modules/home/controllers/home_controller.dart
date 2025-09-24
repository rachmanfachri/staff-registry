import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final staffId = ''.obs;
  final staffName = ''.obs;
  final hobby = ''.obs;
  final password = ''.obs;
  final passwordConfirmation = ''.obs;
  final isValid = true;

  final formKey = GlobalKey<FormState>();

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  validateData() {
    if (formKey.currentState!.validate()) {
      // if form is valid, call API to ReqRes here
    }
  }

  bool validateContent(RxString rxVar) {
    return rxVar.value.isNotEmpty;
  }

  validatePassword() {
    if (password.value == passwordConfirmation.value) {
      return 'Password doesn\'t match';
    }
  }
}
