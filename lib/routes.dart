import 'package:admin_e_commerce_app/core/constant/routes.dart';
import 'package:admin_e_commerce_app/core/middleware/mymiddleware.dart';
import 'package:admin_e_commerce_app/view/screen/addshoppingscreen.dart';
import 'package:admin_e_commerce_app/view/screen/auth/signin.dart';
import 'package:admin_e_commerce_app/view/screen/home.dart';
import 'package:admin_e_commerce_app/view/screen/navigationscreen.dart';
import 'package:admin_e_commerce_app/view/screen/orders/acceptedordersscreen.dart';
import 'package:admin_e_commerce_app/view/screen/orders/detailsordersscreen.dart';
import 'package:admin_e_commerce_app/view/screen/orders/pendingordersscreen.dart';
import 'package:admin_e_commerce_app/view/screen/settingsscreen.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

List<GetPage<dynamic>>? getPages = [
  GetPage(name: '/', page: () => SigninScreen(), middlewares: [Mymiddleware()]),
  GetPage(name: AppRoute.navigation, page: () => Navigation()),
  GetPage(name: AppRoute.homescreen, page: () => HomeScreen()),
  GetPage(name: AppRoute.settingsscreen, page: () => settingsScreen()),
  GetPage(name: AppRoute.addshoppingscreen, page: () => addShoppingScreen()),
  //ORDERS
  GetPage(name: AppRoute.orderPendingscreen, page: () => orderPendingscreen()),
  GetPage(
    name: AppRoute.orderAcceptedscreen,
    page: () => acceptedOrdersScreen(),
  ),
  GetPage(name: AppRoute.orderdetailsscreen, page: () => detailsOrdersScreen()),
];
