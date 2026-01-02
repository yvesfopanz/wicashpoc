import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wi_cash/core/constants/app_colors.dart';
import 'package:wi_cash/core/constants/app_icons.dart';
import 'package:wi_cash/core/constants/app_images.dart';

class AppAssets {
  AppAssets._();

  /// App Logo
  static Widget appLogo = Image.asset(AppIcons.logo);
  static Widget appLogo1 = Image.asset(AppIcons.logo1);
  static Widget figmaPng = Image.asset(AppImages.figma);
  static Widget mailChampPng = Image.asset(AppImages.mailChamp);
  static Widget chipPng = Image.asset(AppImages.chip);

  /// icons
  static Widget authSignSvg = SvgPicture.asset(AppIcons.authSign);
  static Widget backSvg = SvgPicture.asset(AppIcons.back);
  static Widget france = SvgPicture.asset(AppIcons.france);
  static Widget arrowDownSvg = SvgPicture.asset(AppIcons.arrowDown);
  static Widget face1Svg = SvgPicture.asset(AppIcons.face1);
  static Widget face2Svg = SvgPicture.asset(AppIcons.face2);
  static Widget fingerSvg = SvgPicture.asset(AppIcons.finger);
  static Widget dialogFace = SvgPicture.asset(AppIcons.dialogFace);
  static Widget minusSvg = SvgPicture.asset(AppIcons.minus, fit: BoxFit.scaleDown);
  static Widget plusSvg = SvgPicture.asset(AppIcons.plus, fit: BoxFit.scaleDown);
  static Widget selectedSvg = SvgPicture.asset(AppIcons.selected);
  static Widget topPreviewSvg = SvgPicture.asset(AppIcons.topPreview);
  static Widget bottomPreviewSvg = SvgPicture.asset(AppIcons.bottomPreview);
  static Widget dateSvg = SvgPicture.asset(AppIcons.date);
  static Widget date1Svg = SvgPicture.asset(AppIcons.date1);
  static Widget dropdownSvg = SvgPicture.asset(AppIcons.dropdown);
  static Widget dropdown1Svg = SvgPicture.asset(AppIcons.dropdown1);
  static Widget fieldUserSvg = SvgPicture.asset(AppIcons.user, height: 18, fit: BoxFit.scaleDown);
  static Widget fieldUser1Svg = SvgPicture.asset(AppIcons.user1, height: 18, fit: BoxFit.scaleDown);
  static Widget checkCircleSvg = SvgPicture.asset(AppIcons.checkCircle, height: 18);
  static Widget closeSvg = SvgPicture.asset(AppIcons.close);
  static Widget editSvg = SvgPicture.asset(AppIcons.edit);
  static Widget faqsSvg = SvgPicture.asset(AppIcons.faqs);
  static Widget financeSvg = SvgPicture.asset(AppIcons.finance);
  static Widget freezeSvg = SvgPicture.asset(AppIcons.freeze);
  static Widget gimacPaySvg = SvgPicture.asset(AppIcons.gimacpay);
  static Widget graphSvg = SvgPicture.asset(AppIcons.graph);
  static Widget hideSvg = SvgPicture.asset(AppIcons.hide, fit: BoxFit.scaleDown);
  static Widget homeSvg = SvgPicture.asset(AppIcons.home);
  static Widget instituteSvg = SvgPicture.asset(AppIcons.institute);
  static Widget logoutSvg = SvgPicture.asset(AppIcons.logout);
  static Widget menuSvg = SvgPicture.asset(AppIcons.menu);
  static Widget menuPaymentsSvg = SvgPicture.asset(AppIcons.menuPayments);
  static Widget notificationSvg = SvgPicture.asset(AppIcons.notification);
  static Widget noTransactionSvg = SvgPicture.asset(AppIcons.noTransaction);
  static Widget passwordSvg = SvgPicture.asset(AppIcons.password);
  static Widget paymentSvg = SvgPicture.asset(AppIcons.payment);
  static Widget pFailedSvg = SvgPicture.asset(AppIcons.pFailed);
  static Widget pointsSvg = SvgPicture.asset(AppIcons.points);
  static Widget printSvg = SvgPicture.asset(AppIcons.print);
  static Widget pSuccessSvg = SvgPicture.asset(AppIcons.pSuccess);
  static Widget qrCodeSvg = SvgPicture.asset(AppIcons.qrCode);
  static Widget receivedSvg = SvgPicture.asset(AppIcons.received);
  static Widget searchSvg = SvgPicture.asset(AppIcons.search);
  static Widget sendSvg = SvgPicture.asset(AppIcons.send);
  static Widget settingsSvg = SvgPicture.asset(AppIcons.settings);
  static Widget shareSvg = SvgPicture.asset(AppIcons.share);
  static Widget starSvg = SvgPicture.asset(AppIcons.star);
  static Widget supportSvg = SvgPicture.asset(AppIcons.support);
  static Widget tDateSvg = SvgPicture.asset(AppIcons.tDate);
  static Widget topUpSvg = SvgPicture.asset(AppIcons.topUp);
  static Widget whatsappSvg = SvgPicture.asset(AppIcons.whatsapp);
  static Widget yooMeeSvg = SvgPicture.asset(AppIcons.yooMee);
  static Widget activeHomeSvg = SvgPicture.asset(AppIcons.activeHome);
  static Widget activePaymentsSvg = SvgPicture.asset(AppIcons.activePayments);
  static Widget activeGimacpaySvg = SvgPicture.asset(AppIcons.activeGimacpay);
  static Widget activeYooMeeSvg = SvgPicture.asset(AppIcons.activeYooMee);
  static Widget activePointsSvg = SvgPicture.asset(AppIcons.activePoints);
  static Widget topLineSvg = SvgPicture.asset(AppIcons.topLine);
  static Widget cardSvg = SvgPicture.asset(AppIcons.card);
  static Widget visaSvg = SvgPicture.asset(AppIcons.visa);
  static Widget addCardSvg = SvgPicture.asset(AppIcons.addCard);
  static Widget addMoneySvg = SvgPicture.asset(AppIcons.addMoney);
  static Widget cameraSvg = SvgPicture.asset(AppIcons.camera);
  static Widget callSvg = SvgPicture.asset(AppIcons.call);
  static Widget arrowNextSvg = SvgPicture.asset(AppIcons.arrowNext);
  static Widget masterSvg = SvgPicture.asset(AppIcons.master);
  static Widget exchangeSvg = SvgPicture.asset(AppIcons.exchange);
  static Widget wifiSvg = SvgPicture.asset(AppIcons.wifi);

  static Widget colorSvg({required String iconUrl, Color? color}) =>
      SvgPicture.asset(iconUrl, colorFilter: ColorFilter.mode(color ?? AppColors.primary, BlendMode.srcIn));
}
