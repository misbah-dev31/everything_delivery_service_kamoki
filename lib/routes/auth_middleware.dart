import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:material_ui/material_ui.dart';
import '../routes/app_routes.dart';

class AuthMiddleware extends GetMiddleware {
  final box =GetStorage();

  @override
  RouteSettings? redirect(String? route){
    bool isloggedIn= box.read('isloggedIn')?? false;
    if (!isloggedIn){
      return const RouteSettings(name:AppRoutes.login);
    }
    return null;
  }
}
