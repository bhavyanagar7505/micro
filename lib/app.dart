import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:microanimations/core/themes/app_theme.dart';
import 'package:microanimations/features/amount_entry/presentations/pages/amount_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(

      designSize: const Size(375, 812),
      
      minTextAdapt: true,
    
      splitScreenMode: true,
      
      builder: (context, child) {
        return MaterialApp(
          title: 'Micro Animations Test',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          home: const AmountPage(),
        );
      },
    );
  }
}
