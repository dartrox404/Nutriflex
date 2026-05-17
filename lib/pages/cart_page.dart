import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';
import 'package:nutriflex/core/const/extension/app_extension.dart';
import 'package:nutriflex/core/const/sizes/app_sizes.dart';
import 'package:nutriflex/data/model/images_description_model.dart';
import 'package:nutriflex/widgets/cart_page_hero.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key, required this.x});
  final ImagesDescriptionModel x;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.appcolors.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: AppSizes.kspace10,
            horizontal: AppSizes.kspace12,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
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
                        'Nuriflex',
                        style: context.text.titleLarge?.copyWith(
                          fontFamily: 'poppins',
                          color: context.appcolors.primary,
                        ),
                      ),
                      Icon(Iconsax.home, color: context.appcolors.primary),
                    ],
                  ),
                  const Gap(AppSizes.kspace20),
                  Container(
                    width: context.width,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppSizes.kradiusMd),
                      color: context.appcolors.onPrimary,
                    ),
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          'Cart',
                          style: context.text.displaySmall?.copyWith(
                            fontFamily: 'unbounded',
                            fontWeight: FontWeight.normal,
                            color: context.appcolors.primary,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const Gap(AppSizes.kspace20),
                  CartPageHero(x: x),
                ],
              ),
              const Gap(AppSizes.kspace20),
              Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: context.appcolors.onPrimary,
                      borderRadius: BorderRadius.circular(AppSizes.kradiusMd),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Text(
                                'Oder Summary',
                                style: context.text.titleLarge?.copyWith(
                                  fontFamily: 'poppins',
                                  color: context.appcolors.primary,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Subtototal:',
                                style: context.text.bodyLarge?.copyWith(
                                  fontFamily: 'poppins',
                                  color: context.appcolors.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                '\$89.00',
                                style: context.text.bodyLarge?.copyWith(
                                  fontFamily: 'poppins',
                                  color: context.appcolors.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Shipping:',
                                style: context.text.bodyLarge?.copyWith(
                                  fontFamily: 'poppins',
                                  fontWeight: FontWeight.bold,
                                  color: context.appcolors.primary,
                                ),
                              ),
                              Text(
                                '\$Free',
                                style: context.text.bodyLarge?.copyWith(
                                  fontFamily: 'poppins',
                                  fontWeight: FontWeight.bold,

                                  color: context.appcolors.primary,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Taxes:',
                                style: context.text.bodyLarge?.copyWith(
                                  fontFamily: 'poppins',
                                  fontWeight: FontWeight.bold,
                                  color: context.appcolors.primary,
                                ),
                              ),
                              Text(
                                '\$8.15',
                                style: context.text.bodyLarge?.copyWith(
                                  fontFamily: 'poppins',
                                  fontWeight: FontWeight.bold,
                                  color: context.appcolors.primary,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Estimated Total:',
                                style: context.text.bodyLarge?.copyWith(
                                  fontFamily: 'poppins',
                                  color: context.appcolors.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                '\$108.99',
                                style: context.text.titleLarge?.copyWith(
                                  fontFamily: 'poppins',
                                  color: context.appcolors.primary,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Gap(AppSizes.kspace16),
                  SizedBox(
                    width: context.width,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            AppSizes.kradiusLg,
                          ),
                        ),
                        backgroundColor: context.appcolors.primary,
                      ),
                      onPressed: () {},
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          'Procced To Checkout',
                          style: context.text.titleMedium?.copyWith(
                            fontFamily: 'poppins',
                            color: context.appcolors.surface,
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
