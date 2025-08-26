import 'package:cofee_dashboard/core/services/storage_services/supabase_storage_services.dart';
import 'package:cofee_dashboard/features/add_product/views/add_product_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseStorageServices.initSupabase();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(
    Directionality(textDirection: TextDirection.rtl, child: const MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp(
        locale: Locale('ar', 'EG'),
        theme: ThemeData(
          scaffoldBackgroundColor: Color(0xff060607),
          hintColor: Color(0xff828282),
          brightness: Brightness.dark,
        ),
        home: AddProductView(),
      ),
    );
  }
}
