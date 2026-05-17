import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:nutriflex/core/const/extension/app_extension.dart';
import 'package:nutriflex/core/const/sizes/app_sizes.dart';

class MyAppBar extends StatelessWidget {
  const MyAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Icon(
          Iconsax.textalign_left,
          size: AppSizes.kiconXl,
          color: context.appcolors.primary,
        ),
        Text(
          'Nutriflex',
          style: context.text.titleLarge?.copyWith(
            fontFamily: 'poppins',
            fontWeight: FontWeight.bold,
            color: context.appcolors.primary,
          ),
        ),
        Icon(
          Iconsax.shopping_bag,
          color: context.appcolors.primary,
          size: AppSizes.kiconXl,
        ),
      ],
    );
  }
}
