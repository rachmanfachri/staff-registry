import 'dart:nativewrappers/_internal/vm/lib/ffi_allocation_patch.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'config.dart';

Widget textField({
  required String label,
  required RxString rxValue,
  bool isObscured = false,
  Function()? additionalValidator,
}) {
  return Padding(
    padding: const EdgeInsets.all(10.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        TextFormField(
          decoration: InputDecoration(
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: borderColor, width: 2),
              borderRadius: BorderRadius.circular(20),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: mainColor, width: 2),
            ),
            errorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: errorColor, width: 2),
              borderRadius: BorderRadius.circular(20),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: errorColor, width: 2),
            ),
          ),
          obscureText: isObscured,
          onChanged: (value) => rxValue.value = value,
          onTapOutside: (event) {
            FocusScope.of(Get.context!).unfocus();
          },
          validator: (value) {
            if (value == null || value.isEmpty) {
              return '$label could not be empty';
            }

            if (additionalValidator != null) additionalValidator.call();

            return null;
          },
        ),
      ],
    ),
  );
}

Widget actionButton(String label, Function() onSubmit) {
  return Padding(
    padding: EdgeInsets.all(10),
    child: TextButton(
      style: TextButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: mainColor,
        foregroundColor: whiteColor,
        minimumSize: Size.fromHeight(55),
      ),

      onPressed: () {
        onSubmit.call();
      },
      child: Text(label),
    ),
  );
}
