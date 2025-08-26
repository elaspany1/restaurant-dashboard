import 'package:cofee_dashboard/features/all_products/presentation/all_products_cubit/products_cubit.dart';
import 'package:cofee_dashboard/features/all_products/presentation/views/widgets/all_products_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AllProductsView extends StatelessWidget {
  const AllProductsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider<ProductsCubit>(
        create: (context) => ProductsCubit(),
        child: AllProductsViewBody(),
      ),
    );
  }
}
