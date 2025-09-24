import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staff_registry/app/global/config.dart';
import '../../../global/widgets.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  HomeView({super.key});

  final c = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Staff Registry'),
        centerTitle: true,
        backgroundColor: mainColor,
        foregroundColor: whiteColor,
      ),
      body: homeLayout(c),
    );
  }
}

Widget homeLayout(HomeController c) {
  return Container(
    child: Form(
      key: c.formKey,
      child: Column(
        children: [
          textField(label: 'Staff ID', rxValue: c.staffId),
          textField(label: 'Staff Name', rxValue: c.staffName),
          textField(label: 'Hobby', rxValue: c.hobby),
          textField(label: 'Password', rxValue: c.password, isObscured: true),
          textField(
            label: 'Confirm Password',
            rxValue: c.passwordConfirmation,
            isObscured: true,
            additionalValidator: c.validatePassword(),
          ),
          actionButton('Submit', c.validateData),
        ],
      ),
    ),
  );
}
