import 'package:flutter/material.dart';
import 'package:wi_cash/core/core.dart';

class DatePickerField extends StatelessWidget with AppContextMixin {
  final String title;
  final DateTime? selectedDate;
  final Function(DateTime) onDateSelected;
  final DateTime? firstDate;
  final DateTime? lastDate;

  const DatePickerField({
    super.key,
    required this.title,
    required this.selectedDate,
    required this.onDateSelected,
    this.firstDate,
    this.lastDate,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: c.sizes.spacing8,
      children: [
        CFieldTitleText(title: title),
        GestureDetector(
          onTap: () => _showDatePicker(context),
          child: Container(
            width: c.sizes.width(context),
            constraints: BoxConstraints.tight(Size.fromHeight(50)),
            padding: c.paddings.horizontal12,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40),
              border: Border.all(color: selectedDate != null ? AppColors.primary : AppColors.lavenderBlue),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    selectedDate != null
                        ? "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}"
                        : AppStrings.selectDate,
                    style: regularStyle.copyWith(
                      color: selectedDate != null ? AppColors.primary : AppColors.subtitle,
                      fontSize: c.sizes.fontSize14,
                    ),
                  ),
                ),
                selectedDate != null ? AppAssets.date1Svg : AppAssets.dateSvg,
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _showDatePicker(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now().subtract(Duration(days: 365 * 25)),
      firstDate: firstDate ?? DateTime(1900),
      lastDate: lastDate ?? DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColors.primary,
              onSurface: AppColors.primary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != selectedDate) {
      onDateSelected(picked);
    }
  }
}
