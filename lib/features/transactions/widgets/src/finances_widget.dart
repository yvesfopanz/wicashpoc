// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:wi_cash/core/core.dart';
// import 'package:wi_cash/features/transactions/transactions.dart';
//
// class FinancesWidget extends StatelessWidget with AppContextMixin {
//   final List<CardFinanceModel> financeItems;
//   final Function(int index) onTap;
//
//   const FinancesWidget({super.key, required this.financeItems, required this.onTap});
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Padding(
//           padding: c.paddings.left16,
//           child: Text(
//             AppStrings.finance,
//             style: semiBoldStyle.copyWith(color: AppColors.darkSlateGray, fontSize: c.sizes.fontSize16),
//           ),
//         ),
//         SizedBox(
//           height: c.sizes.height(context) * 0.13,
//           child: ListView(
//             scrollDirection: Axis.horizontal,
//             padding: c.paddings.h16V8,
//             children: List.generate(financeItems.length, (index) {
//               final item = financeItems[index];
//               return Padding(
//                 padding: c.paddings.right10,
//                 child: GestureDetector(
//                   onTap: () {
//                     onTap(index);
//                   },
//                   child: Container(
//                     height: 90,
//                     width: 90,
//                     padding: c.paddings.all10,
//                     decoration: BoxDecoration(
//                       color: AppColors.white,
//                       borderRadius: BorderRadius.circular(c.sizes.radius20),
//                       boxShadow: [
//                         BoxShadow(color: AppColors.black.withAlpha(20), blurRadius: 40, offset: const Offset(0, 20)),
//                       ],
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Container(
//                           height: 34,
//                           width: 34,
//                           decoration: BoxDecoration(shape: BoxShape.circle, color: item.iconBgColor),
//                           child: Center(
//                             child: SvgPicture.asset(
//                               item.icon,
//                               fit: BoxFit.scaleDown,
//                               height: 18,
//                               colorFilter: ColorFilter.mode(AppColors.white, BlendMode.srcIn),
//                             ),
//                           ),
//                         ),
//                         Text(
//                           item.text,
//                           maxLines: 1,
//                           style: mediumStyle.copyWith(
//                             color: AppColors.subtitle,
//                             fontSize: c.sizes.fontSize12,
//                             overflow: TextOverflow.ellipsis,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               );
//             }),
//           ),
//         ),
//       ],
//     );
//   }
// }
