import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/card_management/card_management.dart';
import 'package:wi_cash/features/transactions/transactions.dart';

class UpdateStatusDialog extends StatefulWidget {
  const UpdateStatusDialog({
    super.key,
    required this.onConfirmTap,
  });

  final Function(UpdateCardStatus status) onConfirmTap;

  @override
  State<UpdateStatusDialog> createState() => _UpdateStatusDialogState();
}

class _UpdateStatusDialogState extends State<UpdateStatusDialog> with AppContextMixin {
  UpdateCardStatus? cardStatus;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Material(
        color: Colors.transparent,
        child: Padding(
          padding: c.paddings.horizontal16,
          child: Container(
            width: c.sizes.width(context),
            padding: c.paddings.h16V20,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(c.sizes.radius30),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Center(
                  child: Container(
                    height: 85,
                    width: 85,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primary.withValues(alpha: 0.1),
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        AppIcons.card1,
                        height: 38,
                        colorFilter: ColorFilter.mode(
                          AppColors.primary,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: c.sizes.spacing20),

                //
                Center(
                  child: Text(
                    'Select Card',
                    style: outfitSemiBoldStyle.copyWith(
                      color: AppColors.darkSlateGray,
                      fontSize: c.sizes.fontSize24,
                    ),
                  ),
                ),
                SizedBox(height: c.sizes.spacing12),
                Center(
                  child: Text(
                    'Select an option below to manage your spending.',
                    style: outfitMediumStyle.copyWith(
                      color: AppColors.slateGray,
                      fontSize: c.sizes.fontSize14,
                    ),
                  ),
                ),

                //
                SizedBox(height: c.sizes.spacing14),
                Builder(
                  builder: (context) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: UpdateCardStatus.values.map((type) {
                        return DialogSelectionItem<UpdateCardStatus>(
                          title: type.title,
                          value: type,
                          onTap: (selected) {
                            cardStatus = selected;
                            setState(() {});
                          },
                          isSelected: cardStatus == type,
                        );
                      }).toList(),
                    );
                  },
                ),

                SizedBox(height: 4),
                CButton(
                  isActive: true,
                  btnText: 'Confirm',
                  onTap: () {
                    if (cardStatus != null) {
                      widget.onConfirmTap(cardStatus!);
                    }
                  },
                ),
                SizedBox(height: 4),
                Center(
                  child: TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      'Cancel',
                      style: outfitMediumStyle.copyWith(
                        color: AppColors.slateGray,
                        fontSize: c.sizes.fontSize14,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
