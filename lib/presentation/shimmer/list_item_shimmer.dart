// import 'package:flutter/material.dart';
// import 'package:nas_iii/core/themes/colors.dart';
// import 'package:nas_iii/generated/l10n.dart';
// import 'package:skeletonizer/skeletonizer.dart';
//
// ///This class is used to show the shimmer effect on Order, shipment screens
// class ListItemShimmer extends StatelessWidget {
//   final String pageName;
//
//   const ListItemShimmer({super.key, required this.pageName});
//
//   @override
//   Widget build(BuildContext context) {
//     return Skeletonizer(
//       effect: ShimmerEffect(
//         baseColor: Colors.grey.shade300,
//         highlightColor: Colors.grey.shade100,
//         duration: const Duration(seconds: 1, microseconds: 500),
//       ),
//       enabled: true,
//       child: pageName == "Remittances"
//           ? Column(
//               children: [
//                 Row(
//                   children: [
//                     Expanded(
//                       child: Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Container(
//                           height: 146.0,
//                           padding: const EdgeInsets.all(20),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             border: Border.all(color: AppColors.lightGrey, width: 0.25),
//                             borderRadius: BorderRadius.circular(8),
//                             boxShadow: [
//                               BoxShadow(
//                                 offset: const Offset(0, 4),
//                                 spreadRadius: 0,
//                                 blurRadius: 9.4,
//                                 color: AppColors.lightGrey,
//                               ),
//                             ],
//                           ),
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 S.of(context).demoText,
//                                 style: Theme.of(context).textTheme.labelMedium,
//                               ),
//                               FittedBox(
//                                 child: Text(
//                                   S.of(context).demoText,
//                                   style: Theme.of(context).textTheme.titleMedium!.copyWith(
//                                     fontSize: 24,
//                                     color: AppColors.primary,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                     Expanded(
//                       child: Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Container(
//                           height: 146.0,
//                           padding: const EdgeInsets.all(20),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             border: Border.all(color: AppColors.lightGrey, width: 0.25),
//                             borderRadius: BorderRadius.circular(8),
//                             boxShadow: [
//                               BoxShadow(
//                                 offset: const Offset(0, 4),
//                                 spreadRadius: 0,
//                                 blurRadius: 9.4,
//                                 color: AppColors.lightGrey,
//                               ),
//                             ],
//                           ),
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 S.of(context).demoText,
//                                 style: Theme.of(context).textTheme.labelMedium,
//                               ),
//                               FittedBox(
//                                 child: Text(
//                                   S.of(context).demoText,
//                                   style: Theme.of(context).textTheme.titleMedium!.copyWith(
//                                     fontSize: 24,
//                                     color: AppColors.primary,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Container(
//                           height: 146.0,
//                           padding: const EdgeInsets.all(20),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             border: Border.all(color: AppColors.lightGrey, width: 0.25),
//                             borderRadius: BorderRadius.circular(8),
//                             boxShadow: [
//                               BoxShadow(
//                                 offset: const Offset(0, 4),
//                                 spreadRadius: 0,
//                                 blurRadius: 9.4,
//                                 color: AppColors.lightGrey,
//                               ),
//                             ],
//                           ),
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 S.of(context).demoText,
//                                 style: Theme.of(context).textTheme.labelMedium,
//                               ),
//                               FittedBox(
//                                 child: Text(
//                                   S.of(context).demoText,
//                                   style: Theme.of(context).textTheme.titleMedium!.copyWith(
//                                     fontSize: 24,
//                                     color: AppColors.primary,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                     Expanded(
//                       child: Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Container(
//                           height: 146.0,
//                           padding: const EdgeInsets.all(20),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             border: Border.all(color: AppColors.lightGrey, width: 0.25),
//                             borderRadius: BorderRadius.circular(8),
//                             boxShadow: [
//                               BoxShadow(
//                                 offset: const Offset(0, 4),
//                                 spreadRadius: 0,
//                                 blurRadius: 9.4,
//                                 color: AppColors.lightGrey,
//                               ),
//                             ],
//                           ),
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 S.of(context).demoText,
//                                 style: Theme.of(context).textTheme.labelMedium,
//                               ),
//                               FittedBox(
//                                 child: Text(
//                                   S.of(context).demoText,
//                                   style: Theme.of(context).textTheme.titleMedium!.copyWith(
//                                     fontSize: 24,
//                                     color: AppColors.primary,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 Expanded(
//                   child: ListView.builder(
//                     itemBuilder: (BuildContext context, int index) {
//                       return Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Card(
//                           color: Colors.white,
//                           child: Column(
//                             children: [
//                               Padding(
//                                 padding: const EdgeInsets.all(8.0),
//                                 child: _buildHeaderRow(context),
//                               ),
//                               Padding(
//                                 padding: const EdgeInsets.all(8.0),
//                                 child: _buildMiddleRow(context),
//                               ),
//                               if (pageName == "Shipments") _buildBottomRow(context),
//                             ],
//                           ),
//                         ),
//                       );
//                     },
//                     itemCount: 8,
//                     padding: const EdgeInsets.all(8),
//                   ),
//                 ),
//               ],
//             )
//           : pageName == "Transactions"
//           ? ListView.builder(
//               itemCount: 8,
//               shrinkWrap: true,
//               physics: const NeverScrollableScrollPhysics(),
//               padding: const EdgeInsets.symmetric(vertical: 20),
//               itemBuilder: (context, index) {
//                 return Padding(
//                   padding: const EdgeInsets.only(bottom: 10.0),
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 20.0),
//                     margin: const EdgeInsets.symmetric(horizontal: 30.0),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       border: Border.all(width: 0.2, color: AppColors.lightGrey),
//                       boxShadow: [
//                         BoxShadow(
//                           offset: const Offset(0, 4),
//                           blurRadius: 4,
//                           spreadRadius: 0,
//                           color: AppColors.lightGrey,
//                         ),
//                       ],
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 S.of(context).demoText,
//                                 style: Theme.of(context).textTheme.labelMedium!.copyWith(
//                                   fontWeight: FontWeight.w400,
//                                   fontSize: 16,
//                                 ),
//                               ),
//                               const SizedBox(height: 5),
//                               Text(
//                                 S.of(context).demoText,
//                                 style: Theme.of(context).textTheme.labelMedium!.copyWith(
//                                   fontSize: 12.0,
//                                   fontWeight: FontWeight.w300,
//                                   color: AppColors.lightGrey,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         const SizedBox(width: 20),
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.end,
//                           children: [
//                             Text(
//                               S.of(context).demoText,
//                               style: Theme.of(
//                                 context,
//                               ).textTheme.labelMedium!.copyWith(color: AppColors.lightGrey),
//                             ),
//                             const SizedBox(height: 5),
//                             Text(
//                               S.of(context).demoText,
//                               style: Theme.of(context).textTheme.labelMedium!.copyWith(
//                                 fontWeight: FontWeight.w400,
//                                 fontSize: 12.0,
//                                 color: AppColors.lightGrey,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             )
//           : ListView.builder(
//               itemBuilder: (BuildContext context, int index) {
//                 return Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: Card(
//                     color: Colors.white,
//                     child: Column(
//                       children: [
//                         Padding(
//                           padding: const EdgeInsets.all(8.0),
//                           child: _buildHeaderRow(context),
//                         ),
//                         Padding(
//                           padding: const EdgeInsets.all(8.0),
//                           child: _buildMiddleRow(context),
//                         ),
//                         if (pageName == "Shipments") _buildBottomRow(context),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//               itemCount: 8,
//               padding: const EdgeInsets.all(8),
//             ),
//     );
//   }
//
//   Widget _buildHeaderRow(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         Row(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           mainAxisSize: MainAxisSize.max,
//           children: [
//             Expanded(
//               child: Row(
//                 children: [
//                   Flexible(
//                     child: Text(
//                       'Order 1739442943',
//                       style: Theme.of(
//                         context,
//                       ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w700, fontSize: 16),
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                   ),
//                   const SizedBox(width: 8),
//                   const Icon(Icons.copy, color: Colors.grey),
//                 ],
//               ),
//             ),
//             const SizedBox(width: 8),
//             const Icon(Icons.more, color: Colors.grey),
//           ],
//         ),
//         Text(
//           S.of(context).demoText,
//           maxLines: 1,
//           overflow: TextOverflow.ellipsis,
//           style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//             fontWeight: FontWeight.w400,
//             fontSize: 12,
//             color: AppColors.lightGrey,
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildMiddleRow(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Expanded(
//           child: Row(
//             children: [
//               const Icon(Icons.copy, color: Colors.grey, size: 48),
//               const SizedBox(width: 8),
//               Flexible(
//                 child: Text(
//                   S.of(context).demoText,
//                   style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                     fontWeight: FontWeight.w500,
//                     fontSize: 14,
//                     color: AppColors.lightGrey,
//                   ),
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//               ),
//             ],
//           ),
//         ),
//         const SizedBox(width: 8),
//         Text("&10000", style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 16)),
//         const SizedBox(width: 12),
//         Container(
//           decoration: BoxDecoration(
//             border: Border.all(color: AppColors.lightGrey),
//             borderRadius: BorderRadius.circular(15),
//           ),
//           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//           child: Text(
//             S.of(context).demoText,
//             style: Theme.of(context).textTheme.headlineSmall?.copyWith(
//               color: AppColors.lightGrey,
//               fontSize: 14,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildBottomRow(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(8),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: const BorderRadius.only(
//           bottomLeft: Radius.circular(15),
//           bottomRight: Radius.circular(15),
//         ),
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             flex: 1,
//             child: Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: SizedBox(
//                 height: 24,
//                 child: Text(
//                   S.of(context).demoText,
//                   style: Theme.of(
//                     context,
//                   ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.normal),
//                 ),
//               ),
//             ),
//           ),
//           Expanded(
//             flex: 2,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   S.of(context).demoText,
//                   style: Theme.of(
//                     context,
//                   ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.normal),
//                 ),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: FittedBox(
//                         child: Text(
//                           "1215448781133",
//                           style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                             fontWeight: FontWeight.normal,
//                             fontSize: 12,
//                           ),
//                         ),
//                       ),
//                     ),
//                     const Padding(
//                       padding: EdgeInsets.only(left: 4.0),
//                       child: Icon(Icons.copy, color: Colors.grey),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//           Expanded(
//             flex: 2,
//             child: SizedBox(
//               height: 30,
//               child: Padding(
//                 padding: const EdgeInsets.only(left: 12.0),
//                 child: ElevatedButton(
//                   onPressed: () {},
//                   style: ElevatedButton.styleFrom(
//                     backgroundBuilder: (context, states, child) {
//                       return Container(
//                         decoration: BoxDecoration(color: AppColors.lightGrey),
//                         child: child,
//                       );
//                     },
//                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//                     elevation: 0,
//                   ),
//                   child: Text(
//                     S.of(context).demoText,
//                     style: Theme.of(context).textTheme.bodyMedium?.copyWith(
//                       fontWeight: FontWeight.w600,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
