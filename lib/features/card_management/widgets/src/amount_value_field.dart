import 'package:flutter/material.dart';
import 'package:wi_cash/core/core.dart';

class AmountValueField extends StatefulWidget {
  final ValueChanged<double>? onAmountChanged;
  final double initialAmount;

  const AmountValueField({
    super.key,
    this.onAmountChanged,
    this.initialAmount = 0.0,
  });

  @override
  State<AmountValueField> createState() => _AmountValueFieldState();
}

class _AmountValueFieldState extends State<AmountValueField> with AppContextMixin {
  late TextEditingController amountController;
  late double transferAmount;

  @override
  void initState() {
    transferAmount = widget.initialAmount;
    amountController = TextEditingController(
      text: transferAmount > 0 ? transferAmount.toStringAsFixed(0) : '',
    );
    super.initState();
  }

  @override
  void dispose() {
    amountController.dispose();
    super.dispose();
  }

  void _updateAmountFromInput(double value) {
    setState(() {
      transferAmount = value;
    });
    widget.onAmountChanged?.call(value);
  }

  void _selectChipAmount(int amount) {
    setState(() {
      transferAmount = amount.toDouble();
      amountController.text = amount.toString();
    });
    widget.onAmountChanged?.call(amount.toDouble());
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Amount to transfer',
          style: mediumStyle.copyWith(
            color: AppColors.subtitle,
            fontSize: c.sizes.fontSize14,
          ),
        ),
        SizedBox(height: 12),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CCurrencyInputField(
              controller: amountController,
              initialValue: 0.0,
              onValueChanged: (value) {
                final double val = value;
                _updateAmountFromInput(val);
              },
            ),
            Padding(
              padding: c.paddings.bottom4,
              child: Text(
                'FCFA',
                style: mediumStyle.copyWith(
                  color: AppColors.subtitle,
                  fontSize: c.sizes.fontSize10,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: c.sizes.height(context) * 0.1),

        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: List.generate(4, (index) {
            List<int> values = [10, 25, 50, 100];
            int chipValue = values[index] * 1000;
            bool isSelected = transferAmount == chipValue;
            return Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => _selectChipAmount(chipValue),
                borderRadius: BorderRadius.circular(c.sizes.radius50),
                splashColor: AppColors.black.withValues(alpha: 0.05),
                child: Ink(
                  padding: c.paddings.h16V10,
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primary : AppColors.almostWhite,
                    borderRadius: BorderRadius.circular(c.sizes.radius50),
                    border: Border.all(
                      color: isSelected ? AppColors.primary : AppColors.subtitle.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Text(
                    '${values[index]}k',
                    style: mediumStyle.copyWith(
                      color: isSelected ? AppColors.white : AppColors.subtitle,
                      fontSize: c.sizes.fontSize14,
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}
