import 'package:cofee_dashboard/core/widgets/products_stack.dart';
import 'package:cofee_dashboard/features/all_products/domain/entities/product_entity.dart';
import 'package:cofee_dashboard/features/all_products/presentation/all_products_cubit/products_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AllProductsViewBody extends StatefulWidget {
  const AllProductsViewBody({super.key});

  @override
  State<AllProductsViewBody> createState() => _AllProductsViewBodyState();
}

class _AllProductsViewBodyState extends State<AllProductsViewBody> {
  List<ProductEntity>? products;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    context.read<ProductsCubit>().getAllProducts();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
        padding: EdgeInsets.only(top: 65.h, right: 20.w, left: 22.w),
        scrollDirection: Axis.vertical,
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
            'جميع المنتجات',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.w400),
          ),
          SizedBox(
            height: 25.h,
          ),
          BlocBuilder<ProductsCubit, ProductsState>(
            builder: (context, state) {
              if (state is GetProductsLoading) {
                return Center(child: CircularProgressIndicator());
              }

              if (state is GetProductsFailed) {
                return Center(
                  child: Text('فشلت العملية أو القائمة فارغة',
                      style: GoogleFonts.katibeh(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: const Color.fromARGB(255, 168, 52, 52))),
                );
              }

              products = BlocProvider.of<ProductsCubit>(context).allProducts;

              if (products == null) {
                return Center(
                  child: Text('لا توجد منتجات حالياً',
                      style: GoogleFonts.katibeh(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: const Color.fromARGB(255, 168, 52, 52))),
                );
              }

              return GridView.builder(
                padding: EdgeInsets.only(top: 33.h),
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 18.h,
                  crossAxisSpacing: 18.w,
                ),
                itemCount: products!.length,
                itemBuilder: (context, i) {
                  final product = products![i];
                  return ProductStack(
                    i: i,
                    productEntity: product,
                    onDelete: () {
                      BlocProvider.of<ProductsCubit>(context).deleteProduct(
                        id: product.id,
                        image: product.image,
                      );
                    },
                  );
                },
              );
            },
          )
        ]);
  }
}
