import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';
import 'package:wi_cash/core/core.dart';
import 'package:wi_cash/features/card_management/card_management.dart';
import 'package:wi_cash/features/card_management/providers/src/card_design.dart';
import 'package:wi_cash/features/transactions/transactions.dart';

part 'card_request_service.g.dart';

@riverpod
class CardRequestService extends _$CardRequestService {
  @override
  FutureOr<VirtualCardResponse?> build() async {
    final savedAccountId = await AppPrefs.getVirtualAccountId();
    final savedLast4 = await AppPrefs.getLast4Digits();

    if (savedAccountId != null && savedLast4 != null) {
      final accountIdInt = int.tryParse(savedAccountId);
      if (accountIdInt != null) {
        Future.microtask(() => ref.read(cardBalanceServiceProvider.notifier).getCardBalance(accountId: accountIdInt));
        return VirtualCardResponse(
          registrationAccountId: accountIdInt,
          registrationLast4Digits: savedLast4,
        );
      }
    }
    return null;
  }

  Future<void> createVirtualCard({required CardType cardType}) async {
    state = const AsyncLoading();

    try {
      final dio = ref.read(networkServiceProvider());

      final String uuid = const Uuid().v4();

      final requestBody = CardRequestModel(
        clientId: EnvConfig.clientId,
        clientSecret: EnvConfig.clientSecret,
        grantType: 'rest_partnership',
        requestId: uuid,
        firstName: "Samuel Aymard",
        lastName: "BAMAL",
        preferredName: "Samuel Aymard BAMAL",
        address1: "Rue Surcouf",
        city: "Douala",
        country: "CM",
        stateRegion: "LT",
        postalCode: "00000",
        birthDate: "23-SEP-1990",
        idType: 1,
        idValue: "Passport",
        cardMobilePhone: CardMobilePhone(
          countryCode: "237",
          number: "659464416",
        ),
        emailAddress: "samuel.bamal@yoomee.cm",
      );

      final username = EnvConfig.username, password = EnvConfig.password;

      String basicAuth = 'Basic ${base64Encode(utf8.encode('$username:$password'))}';

      final response = await dio.post(
        'run/mastercardgen',
        data: requestBody.toJson(),
        options: Options(
          headers: {
            'Content-Type': 'application/json-patch+json',
            'Authorization': basicAuth,
          },
          responseType: ResponseType.plain,
        ),
      );

      dynamic responseData = response.data;
      Map<String, dynamic> jsonMap;

      if (responseData is String) {
        jsonMap = jsonDecode(responseData);
      } else {
        jsonMap = responseData as Map<String, dynamic>;
      }

      if (kDebugMode) {
        print("✅ SUCCESS: ${jsonMap.toString()}");
      }

      final result = VirtualCardResponse.fromJson(jsonMap);

      if (result.registrationAccountId != null) {
        final accountId = result.registrationAccountId!;
        await AppPrefs.saveVirtualAccountId(accountId.toString());

        if (result.registrationLast4Digits != null) {
          await AppPrefs.saveLast4Digits(result.registrationLast4Digits!);
        }
        await ref.read(cardDesignProvider.notifier).setDesign(cardType);
        await ref.read(cardBalanceServiceProvider.notifier).getCardBalance(accountId: accountId);
        if (kDebugMode) {
          print("💾 Account ID Saved: ${result.registrationAccountId}");
        }
      }

      state = AsyncData(result);
    } catch (e, stack) {
      state = AsyncError(e, stack);
    }
  }
}
