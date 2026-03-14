// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class archiveOrdersScreen extends StatelessWidget {
//   const archiveOrdersScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     Get.put(ArchiveordersControllerImp());

//     return Scaffold(
//       appBar: AppBar(title: const Text('Archive')),
//       body: Container(
//         padding: const EdgeInsets.all(10),
//         child: GetBuilder<ArchiveordersControllerImp>(
//           builder: (controller) => HandelingDataView(
//             statusRequest: controller.statusRequest,
//             widget: ListView.builder(
//               itemCount: controller.data.length,
//               itemBuilder: (context, index) =>
//                   Archivecardorderlist(listdata: controller.data[index]),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
