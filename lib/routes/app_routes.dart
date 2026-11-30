import 'package:every_thing_dilevery/screens/admins/admin_dashboard.dart';
import 'package:every_thing_dilevery/screens/authentication/login.dart';
import 'package:every_thing_dilevery/screens/rider/rider%20dashboard.dart';
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
class AppRoutes {
static const login='/login';
static const dashboard='/dashboard';
static const rider_dashboard='/rider_dashboard';
static final pages=[
  GetPage(name: login, 
  page: () => LoginScreen()),

  GetPage(name: dashboard,
   page: () => AdminDashboard()),
  
  GetPage(name: rider_dashboard, 
  page: ()=>RiderDashboard()),

];
}