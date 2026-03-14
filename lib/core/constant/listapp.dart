// ignore_for_file: non_constant_identifier_names

import 'package:admin_e_commerce_app/view/screen/orders/acceptedordersscreen.dart';
import 'package:admin_e_commerce_app/view/screen/orders/pendingordersscreen.dart';
import 'package:admin_e_commerce_app/view/screen/settingsscreen.dart';
import 'package:flutter/cupertino.dart';

class listApp {
  List<IconData> Icons = [
    CupertinoIcons.home,
    CupertinoIcons.shopping_cart,
    CupertinoIcons.settings,
  ];
  List<Widget> pages = [
    orderPendingscreen(),
    acceptedOrdersScreen(),
    settingsScreen(),
  ];
}
