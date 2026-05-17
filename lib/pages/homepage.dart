import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:nutriflex/core/const/extension/app_extension.dart';
import 'package:nutriflex/core/const/sizes/app_sizes.dart';
import 'package:nutriflex/widgets/app_drawer.dart';
import 'package:nutriflex/widgets/hompage_cateogry_row.dart';
import 'package:nutriflex/widgets/homepage_footer.dart';
import 'package:nutriflex/widgets/homepage_main_body.dart';
import 'package:nutriflex/widgets/homepage_header.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(),
      backgroundColor: context.appcolors.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: AppSizes.kspace10,
            horizontal: AppSizes.kspace8,
          ),
          child: Column(
            children: [
              HomepageHeader(),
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
              HompageCateogryRow(),
              const Gap(AppSizes.kspace20),
              HomepageMainBody(),
              HomepageFooter(),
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
                    builder: (context) {
                      Future.delayed(const Duration(seconds: 2), () {
                        // ignore: use_build_context_synchronously
                        context.pop();
                      });
                      return Lottie.asset(
                        'assets/animations/Check Mark.json',
                        repeat: false,
                        height: 100,
                      );
                    },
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
