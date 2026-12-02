import 'package:flutter/material.dart';
import 'package:crash_pilot_demo/core/constants/custom_color.dart';
import 'package:crash_pilot_demo/core/constants/dimension.dart';
import 'package:crash_pilot_demo/core/constants/text_style.dart';
import 'package:crash_pilot_demo/feature/profile/model/partner_profile_model.dart';

/// Stats section displaying partner rating and completed orders.
class ProfileStatsSection extends StatelessWidget {
  final PartnerProfileModel profile;

  const ProfileStatsSection({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _StatTile(
            label: 'Partner Rating',
            value: '${profile.rating} ★',
            color: CustomColor.warning,
          ),
        ),
        12.width,
        Expanded(
          child: _StatTile(
            label: 'Completed Orders',
            value: '${profile.completedOrders}',
            color: CustomColor.success,
          ),
        ),
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _StatTile({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: CustomColor.surface,
        borderRadius: BorderRadius.circular(12),
        border: const Border.fromBorderSide(BorderSide(color: CustomColor.border)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: textStyle14(context, color: CustomColor.textSecondary),
          ),
          6.height,
          Text(
            value,
            style: appTextStyle(
              context,
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
