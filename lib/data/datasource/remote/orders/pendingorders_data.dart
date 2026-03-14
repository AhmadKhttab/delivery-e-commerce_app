import 'package:admin_e_commerce_app/core/class/crud.dart';
import 'package:admin_e_commerce_app/core/constant/apilink.dart';

class PendingordersData {
  Crud crud;

  PendingordersData(this.crud);

  getData() async {
    var response = await crud.postData(Applink.pending, {});
    return response.fold((l) => l, (r) => r);
  }

  approveOrder(String userid, String orderid, String deliveryid) async {
    var response = await crud.postData(Applink.approve, {
      "userid": userid,
      "orderid": orderid,
      "deliveryid": deliveryid,
    });
    return response.fold((l) => l, (r) => r);
  }
}
