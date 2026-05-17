import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:iconsax/iconsax.dart';
import 'package:nutriflex/core/const/extension/app_extension.dart';
import 'package:nutriflex/core/const/sizes/app_sizes.dart';
import 'package:nutriflex/data/provider/digit_provider.dart';

class HomepageFooter extends ConsumerWidget {
  const HomepageFooter({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(digitProvider);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '\$89.00',
          style: context.text.titleLarge?.copyWith(
            fontFamily: 'poppins',
            color: context.appcolors.primary,
          ),
        ),
        Row(
          children: [
            GestureDetector(
              onTap: () => ref.read(digitProvider.notifier).state--,
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: context.appcolors.onPrimary,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Icon(Iconsax.minus, color: context.appcolors.primary),
                ),
              ),
            ),
            const Gap(AppSizes.kspace8),
            Text(
              state.toString(),
              style: context.text.titleLarge?.copyWith(
                fontFamily: 'poppins',
                color: context.appcolors.primary,
              ),
            ),
            const Gap(AppSizes.kspace8),
            GestureDetector(
              onTap: () => ref.read(digitProvider.notifier).state++,
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: context.appcolors.onPrimary,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Icon(Iconsax.add, color: context.appcolors.primary),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
