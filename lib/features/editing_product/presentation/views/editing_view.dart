import 'dart:io';

import 'package:cofee_dashboard/core/constants.dart';
import 'package:cofee_dashboard/core/widgets/custom_text_field.dart';
import 'package:cofee_dashboard/features/add_product/views/add_product_view.dart';
import 'package:cofee_dashboard/features/all_products/domain/entities/product_entity.dart';
import 'package:cofee_dashboard/features/editing_product/presentation/Editing_product_cubit/editing_product_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

class EditingView extends StatefulWidget {
  const EditingView({super.key, required this.productEntity});
  final ProductEntity productEntity;

  @override
  State<EditingView> createState() => _EditingViewState();
}

class _EditingViewState extends State<EditingView> {
  final titleController = TextEditingController();
  final subtitleController = TextEditingController();
  final priceController = TextEditingController();
  final imageController = TextEditingController();
  final idController = TextEditingController();
  GlobalKey<FormState> formState = GlobalKey<FormState>();
  File? file;
  CategoryType selectedCategory = CategoryType.hotDrinks;
  @override
  void initState() {
    super.initState();
    titleController.text = widget.productEntity.title;
    subtitleController.text = widget.productEntity.subTitle;
    priceController.text = widget.productEntity.price.toString();
  }

  @override
  void dispose() {
    titleController.dispose();
    subtitleController.dispose();
    priceController.dispose();
    imageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: BlocProvider<EditingProductCubit>(
      create: (_) => EditingProductCubit(),
      child: BlocListener<EditingProductCubit, EditingProductState>(
        listener: (context, state) {
          if (state is EditingProductSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );

            // هنا الحل:
            WidgetsBinding.instance.addPostFrameCallback((_) {
              Navigator.of(context).pushReplacement(MaterialPageRoute(
                  builder: (c) => AddProductView())); // أو push لأي صفحة تانية
            });
          } else if (state is EditingProductFailed) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        child: SingleChildScrollView(
          padding: EdgeInsets.only(top: 94.h, right: 19.w, left: 20.w),
          child: Form(
            key: formState,
            child: Column(
              children: [
                Image.asset(
                  'assets/images/vector.png',
                  height: 44.h,
                  width: 54.w,
                ),
                SizedBox(
                  height: 21.h,
                ),
                Text(
                  'تعديل المنتج الحالي',
                  style:
                      TextStyle(fontSize: 24.sp, fontWeight: FontWeight.w400),
                ),
                SizedBox(
                  height: 25.h,
                ),
                CustomTextField(
                  controller: titleController,
                  labelText: 'العنوان',
                  hintText: 'أدخل اسم المنتج',
                ),
                SizedBox(
                  height: 8.h,
                ),
                CustomTextField(
                  controller: subtitleController,
                  labelText: 'الوصف',
                  hintText: 'أدخل وصفًا',
                  maxLines: 2,
                ),
                SizedBox(
                  height: 8.h,
                ),
                CustomTextField(
                  controller: priceController,
                  labelText: 'السعر',
                  hintText: 'أدخل السعر',
                ),
                SizedBox(
                  height: 8.h,
                ),
                IconButton(
                    onPressed: () async {
                      XFile? image = await ImagePicker().pickImage(
                          source: ImageSource.gallery,
                          maxHeight: 50.h,
                          maxWidth: 50.w);
                      if (image == null) {
                        return;
                      }

                      setState(() {
                        file = File(image.path);
                      });
                    },
                    icon: Image.asset('assets/images/uploadd.png')),
                file == null
                    ? SizedBox(
                        height: 10.h,
                      )
                    : CircleAvatar(
                        radius: 40.r,
                        backgroundImage: FileImage(
                          File(file!.path),
                        ),
                      ),
                const SizedBox(height: 16),
                DropdownButtonFormField<CategoryType>(
                  value: selectedCategory,
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        selectedCategory = value;
                      });
                    }
                  },
                  decoration: InputDecoration(
                    labelText: 'اختر التصنيف',
                    border: OutlineInputBorder(),
                  ),
                  items: categoriesTypes.map((category) {
                    return DropdownMenuItem(
                      value: category,
                      child: Text(categoryLabels[category] ?? category.name),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 24),
                BlocBuilder<EditingProductCubit, EditingProductState>(
                  builder: (context, state) {
                    if (state is EditingProductLoading) {
                      return Center(child: CircularProgressIndicator());
                    }

                    return MaterialButton(
                      shape: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.r)),
                      color: Color.fromARGB(255, 156, 110, 63),
                      height: 63.h,
                      padding: EdgeInsets.only(
                          top: 15.h, bottom: 15.h, right: 90.w, left: 90.h),
                      onPressed: () {
                        if (formState.currentState!.validate()) {
                          final cubit = context.read<EditingProductCubit>();
                          cubit.upDateData(
                            file: file,
                            productEntity: widget.productEntity,
                            title: titleController.text,
                            subtitle: subtitleController.text,
                            image: widget.productEntity.image,
                            category: selectedCategory.name,
                            id: widget.productEntity.id,
                            price: double.parse(priceController.text),
                          );
                        }
                      },
                      child: Text('حفظ'),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    ));
  }
}
