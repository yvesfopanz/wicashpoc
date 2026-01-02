import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wi_cash/core/core.dart';

class DialogSelectionItem<T> extends StatelessWidget with AppContextMixin {
  const DialogSelectionItem({
    super.key,
    required this.title,
    required this.value,
    required this.onTap,
    this.isSelected = false,
    this.helperText,
  });

  final T value;
  final Function(T) onTap;
  final String title;
  final bool isSelected;
  final String? helperText;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: c.paddings.bottom10,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => onTap(value),
              borderRadius: BorderRadius.circular(c.sizes.radius20),
              splashColor: AppColors.black.withValues(alpha: 0.04),
              child: Ink(
                height: 50,
                width: c.sizes.width(context),
                padding: c.paddings.horizontal14,
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary.withValues(alpha: 0.1) : AppColors.almostWhite,
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.slateGray.withValues(alpha: 0.2),
                  ),
                  borderRadius: BorderRadius.circular(c.sizes.radius20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: outfitMediumStyle.copyWith(
                          color: isSelected ? AppColors.primary : AppColors.subtitle,
                          fontSize: c.sizes.fontSize15,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(width: 8),
                    SizedBox(
                      height: 20,
                      width: 20,
                      child: SvgPicture.asset(
                        isSelected ? AppIcons.selectedCircle : AppIcons.unSelectCircle,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (helperText != null) ...[
            SizedBox(height: c.sizes.spacing10),
            Padding(
              padding: c.paddings.horizontal14,
              child: Text(
                helperText!,
                style: outfitMediumStyle.copyWith(
                  color: AppColors.slateGray,
                  fontSize: c.sizes.fontSize12,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
