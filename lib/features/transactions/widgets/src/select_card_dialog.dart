import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/transactions/transactions.dart';

class SelectCardDialog extends StatefulWidget {
  const SelectCardDialog({
    super.key,
    required this.onConfirmTap,
    this.disableVirtualCards = false,
  });

  final Future<void> Function(String cardType, String? physicalCardNumber) onConfirmTap;
  final bool disableVirtualCards;

  @override
  State<SelectCardDialog> createState() => _SelectCardDialogState();
}

class _SelectCardDialogState extends State<SelectCardDialog> with AppContextMixin {
  CardType? selectedCard;
  TextEditingController cardNumController = TextEditingController();

  bool isLoading = false;

  Future<void> _handleConfirm() async {
    if (selectedCard == null) return;

    setState(() {
      isLoading = true;
    });

    try {
      await widget.onConfirmTap(
        selectedCard!.name,
        cardNumController.text,
      );

      if (mounted) {
        Navigator.pop(context);
      }
    } catch (e) {
      print("Dialog Error: $e");
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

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
                    widget.disableVirtualCards
                        ? 'You already have a virtual card. You can only add a physical card.'
                        : 'Select an option below to manage your spending.',
                    textAlign: TextAlign.center,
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
                      children: CardType.values.map((type) {
                        final bool isVirtual = type != CardType.physicalCard;
                        final bool isDisabled = widget.disableVirtualCards && isVirtual;
                        return IgnorePointer(
                          ignoring: isDisabled || isLoading,
                          child: Opacity(
                            opacity: isDisabled ? 0.4 : 1.0,
                            child: DialogSelectionItem<CardType>(
                              title: type.title + (isDisabled ? " (Active)" : ""),
                              value: type,
                              onTap: (selected) {
                                selectedCard = selected;
                                setState(() {});
                                if (selected != CardType.physicalCard) clearController();
                              },
                              isSelected: selectedCard == type,
                            ),
                          ),
                        );
                      }).toList(),
                    );
                  },
                ),

                if (selectedCard == CardType.physicalCard)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Enter 7-10 digit card identifier',
                        style: outfitMediumStyle.copyWith(
                          color: AppColors.slateGray,
                          fontSize: c.sizes.fontSize12,
                        ),
                      ),
                      SizedBox(height: c.sizes.spacing6),
                      TextFormField(
                        controller: cardNumController,
                        keyboardType: TextInputType.number,
                        maxLength: 10,
                        onTapOutside: (val) {
                          FocusScope.of(context).unfocus();
                        },
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          // TenDigitCardFormatter(),
                        ],
                        style: mediumStyle.copyWith(
                          color: AppColors.subtitle,
                          fontSize: c.sizes.fontSize14,
                        ),
                        decoration: InputDecoration(
                          hintText: 'xxxxxxx',
                          hintStyle: regularStyle.copyWith(
                            color: AppColors.subtitle,
                            fontSize: c.sizes.fontSize14,
                          ),
                          counterText: "",
                          filled: true,
                          fillColor: AppColors.almostWhite,
                          constraints: BoxConstraints(
                            minHeight: 50,
                          ),
                          contentPadding: c.paddings.h12V14,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(c.sizes.radius20),
                            borderSide: BorderSide(
                              color: AppColors.slateGray.withValues(alpha: 0.2),
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(c.sizes.radius20),
                            borderSide: BorderSide(
                              color: AppColors.slateGray.withValues(alpha: 0.2),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(c.sizes.radius20),
                            borderSide: BorderSide(
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: c.sizes.spacing10),
                    ],
                  ),

                SizedBox(height: 4),
                CButton(
                  isActive: selectedCard != null && !isLoading,
                  isLoading: isLoading,
                  btnText: 'Confirm',
                  onTap: _handleConfirm,
                ),
                SizedBox(height: 4),
                Center(
                  child: TextButton(
                    onPressed: isLoading ? null : () => Navigator.pop(context),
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

  void clearController() {
    cardNumController.clear();
  }
}
