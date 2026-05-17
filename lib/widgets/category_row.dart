import 'package:flutter/material.dart';
import 'package:nutriflex/core/const/extension/app_extension.dart';
import 'package:nutriflex/core/const/sizes/app_sizes.dart';
import 'package:nutriflex/data/model/category.dart';

class CategoryRow extends StatefulWidget {
  const CategoryRow({super.key});

  @override
  State<CategoryRow> createState() => _CategoryRowState();
}

class _CategoryRowState extends State<CategoryRow> {
  int tracker = 0;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(
          cateogrylist.length,
          (index) => GestureDetector(
            onTap: () {
              setState(() {
                tracker = index;
              });
            },
            child: Padding(
              padding: const EdgeInsets.only(right: AppSizes.kspace16),
              child: Text(
                cateogrylist[index],
                style: context.text.bodyLarge?.copyWith(
                  fontFamily: 'poppins',
                  fontWeight: tracker == index
                      ? FontWeight.bold
                      : FontWeight.normal,
                  color: tracker == index
                      ? context.appcolors.primary
                      : context.appcolors.tertiary.withValues(alpha: .2),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
