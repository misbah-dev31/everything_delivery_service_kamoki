
import 'package:every_thing_dilevery/routes/auth_middleware.dart';
import 'package:every_thing_dilevery/screens/admin/admin_dashboard.dart';
import 'package:every_thing_dilevery/screens/customer/customer_onboarding.dart';
import 'package:every_thing_dilevery/screens/splash_screen.dart';
import 'package:get/get.dart';
import 'package:every_thing_dilevery/screens/authentication/login.dart';
import 'package:every_thing_dilevery/screens/rider/rider%20dashboard.dart';

class AppRoutes  {
    static const login='/login';
    static const rider_dashboard='/rider_dashboard';
    static const admin_dashboard='/admin_dashboard';
    static const  splash_screen='/splash_screen';
    static const customer_onboarding='/customer_onboarding';

    static final pages=[

        GetPage(
        name: login, 
        page: ()=>LoginScreen()
        ),

          GetPage
        (name: admin_dashboard, 
        page: ()=>AdminDashboard(),
        middlewares: [AuthMiddleware()]
        ),
        
        GetPage(
          name: splash_screen, 
          page: ()=>SplashScreen()),


         GetPage(
          name:  customer_onboarding, 
          page: () =>  CustomerOnboarding ()),
           
      GetPage(
        name: rider_dashboard, 
        page: ()=>RiderDashboard()),


    ];

}