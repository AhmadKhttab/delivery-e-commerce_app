// ignore_for_file: strict_top_level_inference, camel_case_types

import 'package:admin_e_commerce_app/core/class/crud.dart';
import 'package:admin_e_commerce_app/core/constant/apilink.dart';

class acceptedOrdersData {
  Crud crud;

  acceptedOrdersData(this.crud);

  getData(String deliveryid) async {
    var response = await crud.postData(Applink.accepted, {"id": deliveryid});
    return response.fold((l) => l, (r) => r);
  }
}
