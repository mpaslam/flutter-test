import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/services.dart'; 
import 'package:machinetestt/Bloc/CategoryList/category_list_bloc.dart';
import 'package:machinetestt/Bloc/CreateMyFeed/create_my_feed_bloc.dart';
import 'package:machinetestt/Bloc/GetHomeData/get_home_data_bloc.dart';
import 'package:machinetestt/Bloc/GetMyFeed/get_my_feed_bloc.dart';
import 'package:machinetestt/Bloc/Login/login_bloc.dart';
import 'package:machinetestt/Ui/splash_screen.dart';


String basePath = "https://frijo.noviindus.in/api/";

void main() async {
  WidgetsFlutterBinding.ensureInitialized();


  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 898),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => LoginBloc()),
            BlocProvider(create: (context) => CategoryListBloc()),
            BlocProvider(create: (context) => GetHomeDataBloc()),
            BlocProvider(create: (context) => GetMyFeedBloc()),
            BlocProvider(create: (context) => CreateMyFeedBloc()),
          ],
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Flutter Demo',
            theme: ThemeData.dark().copyWith(
              textTheme: GoogleFonts.montserratTextTheme(
                ThemeData.dark().textTheme,
              ),
              inputDecorationTheme: InputDecorationTheme(
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: BorderSide(
                    color: Colors.grey.shade700,
                    width: 1.5,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: const BorderSide(color: Colors.white, width: 1.5),
                ),
                hintStyle: TextStyle(color: Colors.grey.shade600),
              ),
            ),
            home: child,
          ),
        );
      },
      child: const SplashScreen(),
    );
  }
}
