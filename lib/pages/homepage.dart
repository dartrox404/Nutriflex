import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:lottie/lottie.dart';
import 'package:nutriflex/core/const/extension/app_extension.dart';
import 'package:nutriflex/core/const/sizes/app_sizes.dart';
import 'package:nutriflex/widgets/category_row.dart';
import 'package:nutriflex/widgets/footer.dart';
import 'package:nutriflex/widgets/main_body.dart';
import 'package:nutriflex/widgets/my_app_bar.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.appcolors.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: AppSizes.kspace10,
            horizontal: AppSizes.kspace8,
          ),
          child: ListView(
            children: [
              MyAppBar(),
              const Gap(AppSizes.kspace32),
              Text(
                textAlign: TextAlign.center,
                'Supplements',
                style: context.text.displaySmall?.copyWith(
                  fontFamily: 'unbounded',
                  fontWeight: FontWeight.normal,
                  color: context.appcolors.primary,
                ),
              ),
              const Gap(AppSizes.kspace20),
              CategoryRow(),
              const Gap(AppSizes.kspace20),
              MainBody(),
              Footer(),
              const Gap(AppSizes.kspace12),
              SizedBox(
                width: context.width,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: context.appcolors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSizes.kradiusXl),
                    ),
                  ),
                  onPressed: () => showDialog(
                    context: context,
                    builder: (context) => Lottie.asset(
                      'assets/animations/Check Mark.json',
                      height: 100,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(AppSizes.kspace10),
                    child: Text(
                      'Shop Now',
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
        ),
      ),
    );
  }
}
