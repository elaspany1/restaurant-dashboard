import 'dart:io';

import 'package:cofee_dashboard/core/constants.dart';
import 'package:cofee_dashboard/core/widgets/custom_text_field.dart';
import 'package:cofee_dashboard/features/add_product/presentation/add_product_cubit/add_product_cubit.dart';
import 'package:cofee_dashboard/features/all_products/presentation/views/all_products_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart';

class AddProductViewBody extends StatefulWidget {
  const AddProductViewBody({super.key});

  @override
  State<AddProductViewBody> createState() => _AddProductPageState();
}

class _AddProductPageState extends State<AddProductViewBody> {
  final titleController = TextEditingController();
  final subtitleController = TextEditingController();
  final priceController = TextEditingController();
  final imageController = TextEditingController();
  GlobalKey<FormState> formState = GlobalKey<FormState>();
  File? file;
  CategoryType selectedCategory = CategoryType.hotDrinks; // مثال، ممكن تغيره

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
    return BlocProvider<AddProductCubit>(
      create: (_) => AddProductCubit(),
      child: BlocListener<AddProductCubit, AddProductState>(
        listener: (context, state) {
          if (state is AddProductSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          } else if (state is AddProductFailed) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        child: SingleChildScrollView(
          child: Form(
            key: formState,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/coffeescriptlogo.png',
                  height: 44.h,
                  width: 54.w,
                ),
                SizedBox(
                  height: 21.h,
                ),
                Text(
                  'اضافة منتج جديد',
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
                  maxLines: 2,
                  labelText: 'الوصف',
                  hintText: 'أدخل وصفًا',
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
                      var image = await ImagePicker().pickImage(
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
                        height: 25.h,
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
                BlocBuilder<AddProductCubit, AddProductState>(
                  builder: (context, state) {
                    if (state is AddProductLoading) {
                      return Center(child: CircularProgressIndicator());
                    }

                    return Column(
                      children: [
                        MaterialButton(
                          shape: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10.r)),
                          color: Color.fromARGB(255, 156, 110, 63),
                          height: 63.h,
                          padding: EdgeInsets.only(
                              top: 15.h, bottom: 15.h, right: 90.w, left: 90.h),
                          onPressed: () {
                            if (file == null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('يجب اختيار صوره')));
                              return;
                            }
                            if (formState.currentState!.validate()) {
                              final cubit = context.read<AddProductCubit>();
                              
                              cubit.uploadData(file: file!, data: {
                                'title': titleController.text,
                                'sub_title': subtitleController.text,
                                'price': priceController.text,
                                'category': selectedCategory.name,
                                'image': basename(file!.path)
                              });
                            }

                            /*
                             cubit.addProduct(
                                title: titleController.text,
                                subtitle: subtitleController.text,
                                price: priceController.text,
                                image: imageController.text,
                                category: selectedCategory,
                              );*/
                          },
                          child: Text('إضافة مشروب'),
                        ),
                        SizedBox(
                          height: 8.h,
                        ),
                        MaterialButton(
                          shape: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10.r)),
                          color: Color.fromARGB(255, 156, 110, 63),
                          height: 63.h,
                          padding: EdgeInsets.only(
                              top: 15.h, bottom: 15.h, right: 90.w, left: 90.h),
                          onPressed: () {
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (c) => AllProductsView()));
                          },
                          child: Text('عرض المشروبات'),
                        )
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
