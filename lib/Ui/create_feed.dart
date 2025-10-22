import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:machinetestt/Bloc/CategoryList/category_list_bloc.dart';
import 'package:machinetestt/Bloc/CreateMyFeed/create_my_feed_bloc.dart';
import 'package:machinetestt/Repositary/Model/category_list_model.dart';
import 'package:machinetestt/Ui/home_page.dart';
import 'package:machinetestt/Utils/app_colors.dart';
import 'package:machinetestt/widget/category_selection_section.dart';
import 'package:machinetestt/widget/custom_app_bar.dart';
import 'package:machinetestt/widget/dashed_file_picker.dart';
import 'package:machinetestt/widget/description_form_field.dart';

class AddFeedPage extends StatefulWidget {
  const AddFeedPage({super.key});
  @override
  State<AddFeedPage> createState() => _AddFeedPageState();
}

class _AddFeedPageState extends State<AddFeedPage> {
  final _descriptionController = TextEditingController();
  final ImagePicker _picker = ImagePicker();
  File? _videoFile;
  File? _imageFile;
  Set<Category> _selectedCategories = {};

  @override
  void initState() {
    super.initState();
    context.read<CategoryListBloc>().add(FetchCategoryListEvent());
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickVideo() async {
    final XFile? pickedFile = await _picker.pickVideo(source: ImageSource.gallery);
    if (pickedFile != null) setState(() => _videoFile = File(pickedFile.path));
  }

  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) setState(() => _imageFile = File(pickedFile.path));
  }

  // 🔹 2. PASS THE CORRECT CONTEXT TO THIS METHOD
  void _sharePost(BuildContext blocContext) {
    if (_videoFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please select a video.')));
      return;
    }
    if (_imageFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please add a thumbnail image.')));
      return;
    }
    if (_descriptionController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please add a description.')));
      return;
    }
    if (_selectedCategories.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please select at least one category.')));
      return;
    }

    final List<int> selectedCategoryIds = _selectedCategories.map((category) => category.id).toList();

    blocContext.read<CreateMyFeedBloc>().add(
          FetchCreateMyFeedEvent(
            videoFile: _videoFile!,
            imageFile: _imageFile!,
            description: _descriptionController.text.trim(),
            categoryIds: selectedCategoryIds,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CreateMyFeedBloc(),
      child: BlocListener<CreateMyFeedBloc, CreateMyFeedState>(
        listener: (context, state) {
          if (state is CreateMyFeedSuccess) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(const SnackBar(
                content: Text('Post Created Successfully!'),
                backgroundColor: Colors.green,
              ));
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => const HomePage()),
              (Route<dynamic> route) => false,
            );
          }
          if (state is CreateMyFeedError) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(
                content: Text("Error: ${state.message}"),
                backgroundColor: Colors.red,
              ));
          }
        },
        child: Builder(
          builder: (context) { 
            return Scaffold(
              backgroundColor: AppColors.background,
              appBar: CustomAppBar(
                title: 'Add Feed',
                actions: [
                  Padding(
                    padding: EdgeInsets.only(right: 16.w, top: 8.h, bottom: 8.h),
                    child: BlocBuilder<CreateMyFeedBloc, CreateMyFeedState>(
                      builder: (context, state) {
                        if (state is CreateMyFeedLoading) {
                          return const Center(
                              child: SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white)));
                        }
                        return OutlinedButton(
                          onPressed: () => _sharePost(context), 
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: AppColors.primary, width: 1.5),
                            shape: const StadiumBorder(),
                            padding: EdgeInsets.symmetric(horizontal: 20.w),
                          ),
                          child: Text('Share Post',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w600)),
                        );
                      },
                    ),
                  ),
                ],
              ),
              body: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DashedFilePicker(
                      height: 180.h,
                      onTap: _pickVideo,
                      file: _videoFile,
                      placeholderIcon: Icons.upload_file_outlined,
                      placeholderText: 'Select a video from Gallery',
                      selectedTitle: 'Video Selected',
                    ),
                    SizedBox(height: 20.h),
                    DashedFilePicker(
                      height: 100.h,
                      onTap: _pickImage,
                      file: _imageFile,
                      placeholderIcon: Icons.add_photo_alternate_outlined,
                      placeholderText: 'Add a Thumbnail',
                      placeholderIconSize: 30,
                      selectedTitle: 'Image Selected',
                    ),
                    SizedBox(height: 30.h),
                    DescriptionFormField(controller: _descriptionController),
                    SizedBox(height: 30.h),
                    CategorySelectionSection(
                      onSelectionChanged: (selected) {
                        setState(() {
                          _selectedCategories = selected;
                        });
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}