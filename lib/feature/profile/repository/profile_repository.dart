import 'dart:developer';
import 'package:flutter/foundation.dart';
import 'package:crash_pilot_demo/core/constants/custom_log_emoji.dart';
import 'package:crash_pilot_demo/core/network/end_point.dart';
import 'package:crash_pilot_demo/core/network/network_exception.dart';
import 'package:crash_pilot_demo/core/network/network_service.dart';
import 'package:crash_pilot_demo/feature/profile/model/partner_profile_model.dart';

/// Repository responsible for fetching partner profile details.
class ProfileRepository {
  final NetworkService _networkService;

  ProfileRepository(this._networkService);

  Future<PartnerProfileModel> fetchProfile() async {
    try {
      final response = await _networkService.getRequest(
        EndPoint.partnerProfile,
      );
      return PartnerProfileModel.fromJson(response);
    } on NetworkException catch (e) {
      if (kDebugMode) {
        log(
          '${CustomLogEmoji.error} [ProfileRepo] Error: ${e.message}',
          name: 'ProfileRepository',
        );
      }
      rethrow;
    }
  }
}
