import 'package:cofee_dashboard/features/add_product/views/widgets/add_product_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddProductView extends StatelessWidget {
  const AddProductView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(top: 84.h, right: 19.w, left: 20.w),
        child: AddProductViewBody(),
      ),
    );
  }
}
