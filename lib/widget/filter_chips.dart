

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:machinetestt/Bloc/CategoryList/category_list_bloc.dart';
import 'package:machinetestt/Repositary/Model/category_list_model.dart';
import 'package:machinetestt/Utils/app_colors.dart';

class FilterChips extends StatefulWidget {
  const FilterChips({super.key});

  @override
  State<FilterChips> createState() => _FilterChipsState();
}

class _FilterChipsState extends State<FilterChips> {
  int _selectedChipIndex = 0;

  @override
  void initState() {
    super.initState();
    context.read<CategoryListBloc>().add(FetchCategoryListEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoryListBloc, CategoryListState>(
      builder: (context, state) {
        if (state is CategoryListLoading) {
          return SizedBox(
            height: 40.h,
            child: const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            ),
          );
        }
        if (state is CategoryListError) {
          return SizedBox(
            height: 40.h,
            child: Center(
              child: Text(
                'Failed to load categories',
                style: TextStyle(color: Colors.red.shade300),
              ),
            ),
          );
        }
        if (state is CategoryListLoaded) {
          final List<Category> apiCategories =
              state.categoryListModel.categories;
          return SizedBox(
            height: 40.h,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              itemCount: 2 + apiCategories.length,
              itemBuilder: (context, index) {
                final bool isSelected = _selectedChipIndex == index;
                String label;
                IconData? icon;

                if (index == 0) {
                  label = 'Explore';
                  icon = Icons.explore_outlined;
                } else if (index == 1) {
                  label = 'Trending';
                  icon = null;
                } else {
                  label = apiCategories[index - 2].title;
                  icon = null;
                }

                return Padding(
                  padding: EdgeInsets.only(right: 10.w),
                  child: OutlinedButton.icon(
                    onPressed: () => setState(() => _selectedChipIndex = index),
                    icon: icon != null
                        ? Icon(
                            icon,
                            size: 18.sp,
                            color: isSelected
                                ? AppColors.primary
                                : Colors.white,
                          )
                        : const SizedBox.shrink(),
                    label: Text(
                      label,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: isSelected ? AppColors.primary : Colors.white,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      backgroundColor: isSelected
                          ? AppColors.primary.withOpacity(0.1)
                          : Colors.transparent,
                      side: BorderSide(
                        color: isSelected
                            ? AppColors.primary
                            : Colors.grey.shade700,
                        width: 1.5,
                      ),
                      shape: const StadiumBorder(),
                    ),
                  ),
                );
              },
            ),
          );
        }
        return SizedBox(height: 40.h);
      },
    );
  }
}
