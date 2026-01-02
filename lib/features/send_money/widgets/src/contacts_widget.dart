import 'package:flutter/material.dart';
import 'package:wi_cash/core/constants/constants.dart';
import 'package:wi_cash/core/mixins/src/app_context.dart';
import 'package:wi_cash/features/send_money/send_money.dart';

class ContactsWidget extends StatelessWidget with AppContextMixin {
  final List<ContactsModel> contacts;
  final Function(int index) onTap;
  final Function(ContactsModel contact) onDoubleTap;
  final int selectedIndex;

  const ContactsWidget({
    super.key,
    required this.contacts,
    required this.onTap,
    this.selectedIndex = -1,
    required this.onDoubleTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: contacts.length,
      padding: c.paddings.h10V12,
      itemBuilder: (context, index) {
        final item = contacts[index];
        return GestureDetector(
          onTap: () {
            onTap(index);
          },
          onDoubleTap: () {
            onDoubleTap(item);
          },
          child: Stack(
            children: [
              Container(
                padding: c.paddings.all8,
                margin: c.paddings.h6V4,
                decoration: BoxDecoration(
                  color: selectedIndex == index ? AppColors.almostWhite : AppColors.white,
                  borderRadius: BorderRadius.circular(c.sizes.radius20),
                  border: Border.all(color: selectedIndex == index ? AppColors.primary : AppColors.lavenderBlue),
                ),
                child: Row(
                  children: [
                    Container(
                      height: 48,
                      width: 48,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(c.sizes.radius14),
                        image: DecorationImage(image: AssetImage(item.imageUrl), fit: BoxFit.cover),
                      ),
                    ),
                    SizedBox(width: c.sizes.spacing12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.name,
                            style: semiBoldStyle.copyWith(color: AppColors.black, fontSize: c.sizes.fontSize14),
                          ),
                          SizedBox(height: c.sizes.spacing6),
                          Text(
                            item.phone,
                            style: mediumStyle.copyWith(color: AppColors.subtitle, fontSize: c.sizes.fontSize10),
                          ),
                        ],
                      ),
                    ),
                    if (item.isWiCashFav)
                      Container(
                        padding: c.paddings.h6V6,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(c.sizes.radius50),
                          color: AppColors.primary.withAlpha(25),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.star, color: AppColors.primary, size: c.sizes.iconSize10),
                            SizedBox(width: 2),
                            Text(
                              'WiCash',
                              style: regularStyle.copyWith(color: AppColors.primary, fontSize: c.sizes.fontSize8),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              if (selectedIndex == index)
                Positioned(
                  top: 0,
                  right: 0,
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.white, width: 1.5),
                    ),
                    child: AppAssets.checkCircleSvg,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
