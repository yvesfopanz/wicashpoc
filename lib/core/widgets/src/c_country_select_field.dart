import 'package:flutter/material.dart';
import 'package:wi_cash/core/core.dart';

class CCountrySelectField extends StatelessWidget with AppContextMixin {
  final String title;
  final Country? selectedCountry;
  final Function(Country) onCountrySelected;
  final List<Country> countries;

  const CCountrySelectField({
    super.key,
    required this.title,
    required this.selectedCountry,
    required this.onCountrySelected,
    required this.countries,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: c.sizes.spacing8,
      children: [
        CFieldTitleText(title: title),
        GestureDetector(
          onTap: () => _showCountryPicker(context),
          child: Container(
            width: c.sizes.width(context),
            constraints: BoxConstraints.tight(Size.fromHeight(50)),
            padding: c.paddings.horizontal12,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40),
              border: Border.all(color: selectedCountry != null ? AppColors.primary : AppColors.lavenderBlue),
            ),
            child: Row(
              children: [
                if (selectedCountry != null)
                  Text(selectedCountry!.flag, style: TextStyle(fontSize: 20))
                else
                  AppAssets.france,
                SizedBox(width: c.sizes.spacing10),
                Expanded(
                  child: Text(
                    selectedCountry?.name ?? title,
                    style: regularStyle.copyWith(
                      color: selectedCountry != null ? AppColors.primary : AppColors.subtitle,
                      fontSize: c.sizes.fontSize14,
                    ),
                  ),
                ),
                selectedCountry != null ? AppAssets.dropdown1Svg : AppAssets.dropdownSvg,
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _showCountryPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (BuildContext context) {
        return Container(
          height: c.sizes.height(context) * 0.6,
          padding: c.paddings.all16,
          child: Column(
            children: [
              // Handle bar
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(color: AppColors.ghostWhite, borderRadius: BorderRadius.circular(2)),
              ),
              SizedBox(height: c.sizes.spacing12),

              // Title
              Text(
                'Select Country',
                style: semiBoldStyle.copyWith(fontSize: c.sizes.fontSize18, color: AppColors.primary),
              ),
              SizedBox(height: c.sizes.spacing12),

              // Search field (optional)
              // TextField for search functionality if needed

              // Countries list
              Expanded(
                child: ListView.builder(
                  itemCount: countries.length,
                  itemBuilder: (context, index) {
                    final country = countries[index];
                    final isSelected = selectedCountry?.code == country.code;

                    return ListTile(
                      leading: Text(country.flag, style: TextStyle(fontSize: 24)),
                      title: Text(
                        country.name,
                        style: regularStyle.copyWith(
                          color: isSelected ? AppColors.primary : AppColors.primary,
                          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                        ),
                      ),
                      trailing: isSelected ? Icon(Icons.check, color: AppColors.primary) : null,
                      onTap: () {
                        onCountrySelected(country);
                        Navigator.pop(context);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
