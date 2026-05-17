import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:nutriflex/core/const/extension/app_extension.dart';
import 'package:nutriflex/core/const/sizes/app_sizes.dart';
import 'package:nutriflex/data/model/images_list.dart';

class HomepageMainBody extends StatelessWidget {
  const HomepageMainBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      items: imageslist.map((e) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () => context.go('/cart', extra: e),
              child: Image.asset(e.image, height: context.height * .4),
            ),
            const Gap(AppSizes.kspace8),
            Text(
              e.name,
              style: context.text.titleLarge?.copyWith(
                fontFamily: 'poppins',
                color: context.appcolors.primary,
              ),
            ),
            Text(
              textAlign: TextAlign.center,
              e.category,
              style: context.text.bodyLarge?.copyWith(
                fontFamily: 'poppins',
                color: context.appcolors.primary,
              ),
            ),
            Text(
              '${e.weight}mg',
              style: context.text.bodyMedium?.copyWith(
                fontFamily: 'poppins',
                color: context.appcolors.primary,
              ),
            ),
          ],
        );
      }).toList(),
      options: CarouselOptions(
        height: context.height * .6,
        aspectRatio: 16 / 9,
        viewportFraction: 0.8,
        initialPage: 0,
        enableInfiniteScroll: true,
        reverse: false,
        autoPlay: true,
        autoPlayInterval: Duration(seconds: 2),
        autoPlayAnimationDuration: Duration(milliseconds: 800),
        autoPlayCurve: Curves.fastOutSlowIn,
        enlargeCenterPage: true,
        enlargeFactor: 0.3,
        scrollDirection: Axis.horizontal,
      ),
    );
  }
}
