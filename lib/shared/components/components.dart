import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/cubit.dart';

Widget defaultFormFiled({

  bool isPassword = false  ,
  required TextEditingController controller,
  required String label,
  required TextInputType keyboardType,
  required Icon prefix,
  IconData? suffix,
  VoidCallback? suffixPressed,
  required String? Function(String?) validator,
}) => TextFormField(
  obscureText: isPassword,
  controller: controller,
  keyboardType: keyboardType,
  decoration: InputDecoration(
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(5)),
    prefixIcon: prefix,
    label: Text(label),
    suffixIcon:
    suffix != null
        ? IconButton(
      onPressed: suffixPressed ,
      icon: Icon(suffix),
    )
        : null,
  ),
  validator: validator,
);
