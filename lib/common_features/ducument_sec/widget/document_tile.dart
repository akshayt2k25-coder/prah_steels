// import 'package:flutter/material.dart';
// import 'package:prabhusteels/core/constants/app_styles.dart';
// import 'package:prabhusteels/core/widgets/custom_popup_menu.dart';

// class DocumentTile extends StatelessWidget {
//   final String documentNAme;
//   const DocumentTile({super.key, required this.documentNAme});

//   @override
//   Widget build(BuildContext context) {
//     return ListTile(
//       contentPadding: EdgeInsets.zero,
//       leading: Icon(
//         Icons.description_outlined,
//         color: AppColors.red,
//       ),
//       title: AppTexts.fw4fz4(documentNAme),
//       trailing: CustomPopupmenu(
//           iconWidget: const Icon(
//             Icons.more_vert,
//             color: AppColors.black,
//           ),
//           iconColr: AppColors.primary,
//           onSelected: (value) {},
//           itemList: [

//             popupMenuModel(name: "Download", value: 0),
//             popupMenuModel(name: "Delete", value: 1),
//           ]),
//     );
//   }
// }
