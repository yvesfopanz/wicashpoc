import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/get_started/get_started.dart';

class PersonalDataPage extends ConsumerStatefulWidget {
  const PersonalDataPage({super.key});

  @override
  ConsumerState<PersonalDataPage> createState() => _PersonalDataPageState();
}

class _PersonalDataPageState extends ConsumerState<PersonalDataPage> with AppContextMixin {
  late final TextEditingController _firstNameController;
  late final TextEditingController _lastNameController;
  late final TextEditingController _addressController;
  late final TextEditingController _postalCodeController;

  @override
  void initState() {
    super.initState();
    _firstNameController = TextEditingController();
    _lastNameController = TextEditingController();
    _addressController = TextEditingController();
    _postalCodeController = TextEditingController();
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _addressController.dispose();
    _postalCodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(getStartedProvider);
    final notifier = ref.read(getStartedProvider.notifier);

    return CAuthBaseView(
      onBackTap: () {
        NavigationHelper.pop();
      },
      title: AppStrings.personalData,
      subtitle: AppStrings.pleaseEnterYourDetailBelow,
      child: SingleChildScrollView(
        padding: c.paddings.bottom20,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: c.sizes.spacing12,
          children: [
            /// First & Last Name
            Row(
              spacing: c.sizes.spacing10,
              children: [
                Expanded(
                  child: TextFieldWithTitle(
                    title: AppStrings.firstName,
                    controller: _firstNameController,
                    hintText: 'e.g. John',
                    prefixIcon: AppAssets.fieldUserSvg,
                  ),
                ),
                Expanded(
                  child: TextFieldWithTitle(
                    title: AppStrings.lastName,
                    controller: _lastNameController,
                    hintText: 'e.g. Doe',
                    prefixIcon: AppAssets.fieldUserSvg,
                  ),
                ),
              ],
            ),

            /// Select Country Field
            CCountrySelectField(
              title: AppStrings.selectCountry,
              selectedCountry: state.selectedCountry,
              countries: notifier.countries,
              onCountrySelected: (country) => notifier.selectCountry(country),
            ),

            /// Gender Select
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: c.sizes.spacing8,
              children: [
                CFieldTitleText(title: AppStrings.gender),
                SizedBox(
                  height: 50,
                  child: Row(
                    spacing: c.sizes.spacing20,
                    children: notifier.genderOptions.map((gender) {
                      return GenderSelectRadio(
                        onTap: () => notifier.selectGender(gender),
                        isSelected: state.selectedGender == gender,
                        title: gender,
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),

            /// Date of Birth
            DatePickerField(
              title: AppStrings.dateOfBirth,
              selectedDate: state.selectedDateOfBirth,
              onDateSelected: (date) => notifier.selectDateOfBirth(date),
              firstDate: DateTime(1900),
              lastDate: DateTime.now().subtract(const Duration(days: 365 * 16)),
            ),

            /// Address
            TextFieldWithTitle(
              title: AppStrings.address,
              controller: _addressController,
              hintText: AppStrings.enterYourAddress,
            ),

            /// Postal Code
            TextFieldWithTitle(
              title: AppStrings.postalCode,
              controller: _postalCodeController,
              hintText: AppStrings.enterPostalCode,
            ),

            /// Residence Country Field
            CCountrySelectField(
              title: AppStrings.countryOfResidence,
              selectedCountry: state.selectedCountry,
              countries: notifier.countries,
              onCountrySelected: (country) => notifier.selectResidenceCountry(country),
            ),
            SizedBox(height: c.sizes.spacing20),

            /// Done Button
            CButton(
              isActive: true,
              btnText: AppStrings.done,
              onTap: () {
                debugPrint("Name: ${_firstNameController.text}");
                NavigationHelper.push(const SignaturePage());
              },
            ),

            /// Location Link
            Center(
              child: Material(
                color: AppColors.transparent,
                child: InkWell(
                  onTap: () {},
                  child: Text(
                    AppStrings.useMyCurrentLocation,
                    style: semiBoldStyle.copyWith(color: AppColors.primary, fontSize: c.sizes.fontSize16),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
