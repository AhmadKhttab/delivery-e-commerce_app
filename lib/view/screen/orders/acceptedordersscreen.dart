// ignore_for_file: camel_case_types

import 'package:admin_e_commerce_app/controller/orders/acceptedorder_controller.dart';
import 'package:admin_e_commerce_app/core/class/handelingdataview.dart';
import 'package:admin_e_commerce_app/view/widget/cardorderlist.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class acceptedOrdersScreen extends StatelessWidget {
  const acceptedOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(acceptedOrderControllerImp());
    return Scaffold(
      appBar: AppBar(title: Text('Accepted')),
      body: Container(
        padding: EdgeInsets.all(10),
        child: GetBuilder<acceptedOrderControllerImp>(
          builder: (controller) => ListView.builder(
            itemCount: controller.data.length,
            itemBuilder: (context, index) => HandelingDataView(
              statusRequest: controller.statusRequest,
              widget: cardOrderList(listdata: controller.data[index]),
            ),
          ),
        ),
      ),
    );
  }
}
