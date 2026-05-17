import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';
import 'package:nutriflex/core/const/extension/app_extension.dart';
import 'package:nutriflex/core/const/sizes/app_sizes.dart';
import 'package:nutriflex/widgets/drawer_list_tile.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: context.width * .75,
      backgroundColor: context.appcolors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.kradiusXl),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSizes.kspace20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Nutriflex',
                textAlign: TextAlign.center,
                style: context.text.displaySmall?.copyWith(
                  fontFamily: 'poppins',
                  color: context.appcolors.primary,
                ),
              ),
              const Gap(AppSizes.kspace16),
              Row(
                children: [
                  Icon(Iconsax.user, color: context.appcolors.primary),
                  const Gap(AppSizes.kspace8),
                  Text(
                    'Account',
                    style: context.text.titleLarge?.copyWith(
                      fontFamily: 'poppins',
                      color: context.appcolors.primary,
                    ),
                  ),
                ],
              ),
              const Gap(AppSizes.kspace10),
              Padding(
                padding: const EdgeInsets.only(left: AppSizes.kspace32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DrawerListTile(text: 'Profile'),
                    const Gap(2),
                    DrawerListTile(text: 'Addresses'),
                    const Gap(2),
                    DrawerListTile(text: 'Oders'),
                  ],
                ),
              ),
              const Gap(AppSizes.kspace16),
              Row(
                children: [
                  Icon(Iconsax.shop, color: context.appcolors.primary),
                  const Gap(AppSizes.kspace10),
                  Text(
                    'Shop',
                    style: context.text.titleLarge?.copyWith(
                      fontFamily: 'poppins',
                      color: context.appcolors.primary,
                    ),
                  ),
                ],
              ),
              const Gap(AppSizes.kspace10),
              Padding(
                padding: const EdgeInsets.only(left: AppSizes.kspace32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DrawerListTile(text: 'Capsules'),
                    const Gap(2),
                    DrawerListTile(text: 'Tablets'),
                    const Gap(2),
                    DrawerListTile(text: 'Powders'),
                    const Gap(2),
                    DrawerListTile(text: 'New Arrivals'),
                  ],
                ),
              ),
              const Gap(AppSizes.kspace16),
              Row(
                children: [
                  Icon(Iconsax.hospital, color: context.appcolors.primary),
                  const Gap(AppSizes.kspace8),
                  Text(
                    'Plato Series',
                    style: context.text.titleLarge?.copyWith(
                      fontFamily: 'poppins',
                      fontWeight: FontWeight.bold,
                      color: context.appcolors.primary,
                    ),
                  ),
                ],
              ),
              const Gap(AppSizes.kspace10),
              Padding(
                padding: const EdgeInsets.only(left: AppSizes.kspace32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DrawerListTile(text: 'MArinex 270'),
                    const Gap(2),
                    DrawerListTile(text: 'CogniMax 450'),
                  ],
                ),
              ),
              const Gap(AppSizes.kspace16),
              Row(
                children: [
                  Icon(Iconsax.info_circle, color: context.appcolors.primary),
                  const Gap(AppSizes.kspace8),
                  Text(
                    'Support',
                    style: context.text.titleLarge?.copyWith(
                      fontFamily: 'poppins',
                      fontWeight: FontWeight.bold,
                      color: context.appcolors.primary,
                    ),
                  ),
                ],
              ),
              const Gap(AppSizes.kspace10),
              Padding(
                padding: const EdgeInsets.only(left: AppSizes.kspace32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DrawerListTile(text: 'Help Center'),
                    const Gap(2),
                    DrawerListTile(text: 'Contact Us'),
                    const Gap(2),
                    DrawerListTile(text: 'Returns & Refund'),
                  ],
                ),
              ),
              const Gap(AppSizes.kspace16),
              Row(
                children: [
                  Icon(Iconsax.setting, color: context.appcolors.primary),
                  const Gap(AppSizes.kspace8),
                  Text(
                    'Setting',
                    style: context.text.titleLarge?.copyWith(
                      fontFamily: 'poppins',
                      color: context.appcolors.primary,
                    ),
                  ),
                ],
              ),
              const Gap(AppSizes.kspace10),
              Divider(color: context.appcolors.secondary),
              const Gap(AppSizes.kspace10),
              Column(
                children: [
                  Container(
                    width: context.width,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppSizes.kradiusXl),
                      color: context.appcolors.onPrimary,
                    ),
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          'LOGOUT',
                          style: context.text.titleLarge?.copyWith(
                            fontFamily: 'poppins',
                            color: context.appcolors.primary,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const Gap(AppSizes.kspace10),
                  GestureDetector(
                    onTap: () => context.go('/setting'),
                    child: Container(
                      width: context.width,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(AppSizes.kradiusXl),
                        color: context.appcolors.primary,
                      ),
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            'SETTINGS',
                            style: context.text.titleLarge?.copyWith(
                              fontFamily: 'poppins',
                              color: context.appcolors.surface,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
