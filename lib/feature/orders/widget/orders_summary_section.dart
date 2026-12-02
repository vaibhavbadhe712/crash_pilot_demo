import 'package:flutter/material.dart';
import 'package:crash_pilot_demo/core/constants/custom_color.dart';
import 'package:crash_pilot_demo/core/constants/dimension.dart';
import 'package:crash_pilot_demo/core/constants/text_style.dart';
import 'package:crash_pilot_demo/feature/orders/model/order_model.dart';

/// Summary banner showing total order count and revenue.
class OrdersSummarySection extends StatelessWidget {
  final List<OrderModel> orders;

  const OrdersSummarySection({super.key, required this.orders});

  @override
  Widget build(BuildContext context) {
    final totalRevenue = orders.fold<double>(0, (sum, o) => sum + o.amount);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: CustomColor.primary,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Active Partner Orders',
                style: textStyle14(
                  context,
                  color: CustomColor.surface.withValues(alpha: 0.85),
                ),
              ),
              4.height,
              Text(
                '${orders.length} Orders',
                style: appTextStyle(
                  context,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: CustomColor.surface,
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'Total Revenue',
                style: textStyle14(
                  context,
                  color: CustomColor.surface.withValues(alpha: 0.85),
                ),
              ),
              4.height,
              Text(
                '₹${totalRevenue.toStringAsFixed(0)}',
                style: appTextStyle(
                  context,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: CustomColor.surface,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
