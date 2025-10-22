
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:machinetestt/Bloc/CategoryList/category_list_bloc.dart';
import 'package:machinetestt/Repositary/Model/category_list_model.dart';
import 'package:machinetestt/Utils/app_colors.dart';
import 'package:machinetestt/Utils/app_text_styles.dart';

class CategorySelectionSection extends StatefulWidget {
  final Function(Set<Category> selectedCategories) onSelectionChanged;

  const CategorySelectionSection({super.key, required this.onSelectionChanged});

  @override
  State<CategorySelectionSection> createState() => _CategorySelectionSectionState();
}

class _CategorySelectionSectionState extends State<CategorySelectionSection> {
  final Set<Category> _selectedCategories = {};

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Select Categories', style: AppTextStyles.heading2.copyWith(fontSize: 18.sp)),
        SizedBox(height: 16.h),
        BlocBuilder<CategoryListBloc, CategoryListState>(
          builder: (context, state) {
            if (state is CategoryListLoading) {
              return const Center(child: CircularProgressIndicator(color: AppColors.primary));
            }
            if (state is CategoryListError) {
              return Center(child: Text('Could not load categories.', style: TextStyle(color: Colors.red.shade300)));
            }
            if (state is CategoryListLoaded) {
              final categories = state.categoryListModel.categories;
              if (categories.isEmpty) {
                return const Center(child: Text('No categories available.', style: TextStyle(color: Colors.grey)));
              }
              return Wrap(
                spacing: 10.w,
                runSpacing: 10.h,
                children: categories.map((category) {
                  final bool isSelected = _selectedCategories.contains(category);
                  return ChoiceChip(
                    label: Text(category.title),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        if (selected) {
                          _selectedCategories.add(category);
                        } else {
                          _selectedCategories.remove(category);
                        }
                        widget.onSelectionChanged(_selectedCategories);
                      });
                    },
                    backgroundColor: Colors.transparent,
                    selectedColor: AppColors.primary.withOpacity(0.2),
                    labelStyle: TextStyle(
                      color: isSelected ? AppColors.primary : Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 12.sp,
                    ),
                    shape: StadiumBorder(
                      side: BorderSide(
                        color: isSelected ? AppColors.primary : Colors.grey.shade600,
                        width: 1.5,
                      ),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                  );
                }).toList(),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ],
    );
  }
}