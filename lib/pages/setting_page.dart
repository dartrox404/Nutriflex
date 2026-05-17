import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';
import 'package:nutriflex/core/const/extension/app_extension.dart';
import 'package:nutriflex/core/const/sizes/app_sizes.dart';
import 'package:nutriflex/widgets/setting_list.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.appcolors.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.kspace12,
            vertical: AppSizes.kspace10,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => context.go('/home'),
                    child: Icon(
                      Iconsax.arrow_left,
                      color: context.appcolors.primary,
                    ),
                  ),
                  Text(
                    'Nutriflex',
                    style: context.text.titleLarge?.copyWith(
                      fontFamily: 'poppins',
                      color: context.appcolors.primary,
                    ),
                  ),
                  Icon(Iconsax.home, color: context.appcolors.primary),
                ],
              ),
              const Gap(AppSizes.kspace20),
              Column(
                children: [
                  Text(
                    'Settings',
                    style: context.text.displaySmall?.copyWith(
                      fontFamily: 'unbounded',
                      fontWeight: FontWeight.normal,
                      color: context.appcolors.primary,
                    ),
                  ),
                  const Gap(AppSizes.kspace20),
                  CircleAvatar(
                    radius: 80,
                    backgroundImage: AssetImage('assets/images/avatar.webp'),
                  ),
                  const Gap(AppSizes.kspace12),
                  Text(
                    'Arslan Javed',
                    style: context.text.titleLarge?.copyWith(
                      fontFamily: 'poppins',
                      color: context.appcolors.primary,
                    ),
                  ),
                  Text(
                    'arslanjaved57420@gmail.com',
                    style: context.text.titleSmall?.copyWith(
                      fontFamily: 'poppins',
                      color: context.appcolors.primary,
                    ),
                  ),
                  const Gap(AppSizes.kspace20),
                  Column(
                    children: [
                      SettingList(icon: Iconsax.shopping_bag, text: "Oders"),
                      const Gap(2),
                      SettingList(icon: Iconsax.emoji_happy, text: 'WishList'),
                      const Gap(2),
                      SettingList(icon: Iconsax.card, text: 'Payments Methods'),
                    ],
                  ),
                ],
              ),
              const Gap(AppSizes.kspace20),
              Column(
                children: [
                  SettingList(icon: Iconsax.info_circle, text: 'Help Center'),
                  const Gap(2),
                  SettingList(icon: Iconsax.security, text: "Privacy Policy"),
                ],
              ),
              const Gap(AppSizes.kspace20),
              Container(
                decoration: BoxDecoration(
                  color: context.appcolors.primary,
                  borderRadius: BorderRadius.circular(AppSizes.kradiusLg),
                ),
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      'Log Out',
                      style: context.text.titleLarge?.copyWith(
                        fontFamily: 'poppins',
                        color: context.appcolors.surface,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
