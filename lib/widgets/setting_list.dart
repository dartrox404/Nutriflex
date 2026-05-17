import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:nutriflex/core/const/extension/app_extension.dart';
import 'package:nutriflex/core/const/sizes/app_sizes.dart';

class SettingList extends StatelessWidget {
  const SettingList({super.key, required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      tileColor: context.appcolors.onPrimary,
      trailing: Icon(Iconsax.arrow_right_3, color: context.appcolors.primary),
      leading: Icon(icon, color: context.appcolors.primary),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.kradiusLg),
      ),
      title: Text(
        text,
        style: context.text.bodyLarge?.copyWith(
          fontFamily: 'poppins',
          color: context.appcolors.primary,
        ),
      ),
    );
  }
}
