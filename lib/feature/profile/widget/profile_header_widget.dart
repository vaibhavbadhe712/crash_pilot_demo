import 'package:flutter/material.dart';
import 'package:crash_pilot_demo/core/constants/custom_color.dart';
import 'package:crash_pilot_demo/core/constants/dimension.dart';
import 'package:crash_pilot_demo/core/constants/text_style.dart';
import 'package:crash_pilot_demo/feature/profile/model/partner_profile_model.dart';

/// Atomic header card showing partner identity.
class ProfileHeaderWidget extends StatelessWidget {
  final PartnerProfileModel profile;

  const ProfileHeaderWidget({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: CustomColor.surface,
        borderRadius: BorderRadius.circular(14),
        border: const Border.fromBorderSide(BorderSide(color: CustomColor.border)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: CustomColor.primary.withValues(alpha: 0.12),
            child: Text(
              profile.name.isNotEmpty ? profile.name[0].toUpperCase() : 'P',
              style: appTextStyle(
                context,
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: CustomColor.primary,
              ),
            ),
          ),
          14.width,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(profile.name, style: textStyle16(context)),
                4.height,
                Text(
                  profile.email,
                  style: textStyle14(context, color: CustomColor.textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
