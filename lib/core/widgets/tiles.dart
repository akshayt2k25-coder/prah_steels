import 'package:flutter/material.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

Widget menuLisTtile(String name, {required Function onTap}) {
    return ListTile(
      onTap: () {
        onTap();
      },
      title: AppTexts.fw4fz4(name, fontSize: 16),
    );
  }
