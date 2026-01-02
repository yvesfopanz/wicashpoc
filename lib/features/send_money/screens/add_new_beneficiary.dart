import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/send_money/send_money.dart';

class AddNewBeneficiary extends StatefulWidget {
  const AddNewBeneficiary({super.key});

  @override
  State<AddNewBeneficiary> createState() => _AddNewBeneficiaryState();
}

class _AddNewBeneficiaryState extends State<AddNewBeneficiary> with AppContextMixin {
  late final TextEditingController _firstNameController;
  late final TextEditingController _lastNameController;
  late final TextEditingController _phoneController;

  @override
  void initState() {
    super.initState();
    _firstNameController = TextEditingController();
    _lastNameController = TextEditingController();
    _phoneController = TextEditingController();
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CBackgroundWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CAppbarBackBtn(title: AppStrings.addNewBeneficiary),
          SizedBox(height: c.sizes.height(context) * 0.03),
          Expanded(
            child: CMainContainer(
              child: Column(
                children: [
                  Expanded(
                    child: Consumer(
                      builder: (_, ref, _) {
                        final state = ref.watch(sendMoneyProvider);
                        final notifier = ref.read(sendMoneyProvider.notifier);
                        return SingleChildScrollView(
                          padding: c.paddings.all16,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: c.sizes.spacing12,
                            children: [
                              ///
                              Row(
                                spacing: c.sizes.spacing8,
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
                                      hintText: 'e.g. Smith',
                                      prefixIcon: AppAssets.fieldUserSvg,
                                    ),
                                  ),
                                ],
                              ),

                              ///
                              CCountrySelectField(
                                title: AppStrings.selectCountry,
                                selectedCountry: state.selectedCountry,
                                countries: notifier.countries,
                                onCountrySelected: (country) => notifier.selectCountry(country),
                              ),

                              ///
                              TextFieldWithTitle(
                                title: AppStrings.phoneNumber,
                                controller: _phoneController,
                                hintText: '0000000000',
                              ),

                              ///
                              CCountrySelectField(
                                title: AppStrings.countryOfResidence,
                                selectedCountry: state.selectedResidenceCountry,
                                countries: notifier.countries,
                                onCountrySelected: (country) => notifier.selectResidenceCountry(country),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: c.paddings.horizontal16,
                    child: CButton(
                      isActive: true,
                      btnText: AppStrings.addBeneficiary,
                      onTap: () {
                        //NavigationHelper.push(AddNewBeneficiary());
                      },
                    ),
                  ),
                  SizedBox(height: c.sizes.height(context) * 0.032),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
