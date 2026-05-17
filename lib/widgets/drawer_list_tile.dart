import 'package:flutter/material.dart';
import 'package:nutriflex/core/const/extension/app_extension.dart';
import 'package:nutriflex/core/const/sizes/app_sizes.dart';

class DrawerListTile extends StatelessWidget {
  const DrawerListTile({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSizes.kradiusSm),
        color: context.appcolors.onPrimary,
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 5),
        child: Text(
          text,
          style: context.text.bodyLarge?.copyWith(
            fontFamily: 'raleway',
            fontWeight: FontWeight.bold,
            color: context.appcolors.primary,
          ),
        ),
      ),
    );
  }
}
