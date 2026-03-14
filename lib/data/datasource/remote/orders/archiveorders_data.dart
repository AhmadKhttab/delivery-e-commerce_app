import 'package:admin_e_commerce_app/core/class/crud.dart';
import 'package:admin_e_commerce_app/core/constant/apilink.dart';

class archiveOrdersData {
  Crud crud;

  archiveOrdersData(this.crud);

  getData(String deliveryid) async {
    var response = await crud.postData(Applink.archive, {"id": deliveryid});
    return response.fold((l) => l, (r) => r);
  }
}
