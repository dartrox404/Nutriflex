import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:iconsax/iconsax.dart';
import 'package:nutriflex/core/const/extension/app_extension.dart';
import 'package:nutriflex/core/const/sizes/app_sizes.dart';
import 'package:nutriflex/data/model/images_description_model.dart';

class CartPageHero extends StatelessWidget {
  const CartPageHero({super.key, required this.x});
  final ImagesDescriptionModel x;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.appcolors.onPrimary,
        borderRadius: BorderRadius.circular(AppSizes.kradiusMd),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [Icon(Iconsax.trash, color: context.appcolors.primary)],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Image.asset(x.image, height: context.height * .2),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      x.name,
                      style: context.text.titleLarge?.copyWith(
                        fontFamily: 'poppins',
                        color: context.appcolors.primary,
                      ),
                    ),
                    Text(
                      x.category,
                      style: context.text.bodyLarge?.copyWith(
                        fontFamily: 'poppins',
                        color: context.appcolors.primary,
                      ),
                    ),
                    Text(
                      "${x.weight}mg",
                      style: context.text.bodyMedium?.copyWith(
                        fontFamily: 'poppins',
                        color: context.appcolors.primary,
                      ),
                    ),
                    const Gap(AppSizes.kspace12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: context.appcolors.onPrimary,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Icon(
                              Iconsax.minus,
                              color: context.appcolors.primary,
                            ),
                          ),
                        ),
                        const Gap(AppSizes.kspace8),
                        Text(
                          '5',
                          style: context.text.bodyLarge?.copyWith(
                            fontFamily: 'poppins',
                            color: context.appcolors.primary,
                          ),
                        ),
                        const Gap(AppSizes.kspace8),
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: context.appcolors.onPrimary,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Icon(
                              Iconsax.add,
                              color: context.appcolors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
