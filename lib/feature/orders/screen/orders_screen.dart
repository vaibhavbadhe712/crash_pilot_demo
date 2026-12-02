import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:crash_pilot_demo/core/constants/custom_color.dart';
import 'package:crash_pilot_demo/core/constants/dimension.dart';
import 'package:crash_pilot_demo/core/constants/text_style.dart';
import 'package:crash_pilot_demo/core/navigation/navigation.dart';
import 'package:crash_pilot_demo/core/widgets/custom_alert_dialog.dart';
import 'package:crash_pilot_demo/feature/orders/bloc/orders_bloc/orders_bloc.dart';
import 'package:crash_pilot_demo/feature/orders/bloc/orders_bloc/orders_event.dart';
import 'package:crash_pilot_demo/feature/orders/bloc/orders_bloc/orders_state.dart';
import 'package:crash_pilot_demo/feature/orders/widget/order_card_widget.dart';
import 'package:crash_pilot_demo/feature/orders/widget/orders_summary_section.dart';

/// Thin orchestrator screen connecting [OrdersBloc] to atomic widgets.
class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  @override
  void initState() {
    super.initState();
    context.read<OrdersBloc>().add(const LoadOrdersEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColor.background,
      appBar: AppBar(
        backgroundColor: CustomColor.surface,
        elevation: 0,
        title: Text('Partner Orders', style: textStyle16(context)),
        actions: [
          IconButton(
            tooltip: 'Partner Profile',
            icon: const Icon(Icons.person_outline, color: CustomColor.primary),
            onPressed: () => context.push(AppRoutes.profile),
          ),
        ],
      ),
      body: BlocConsumer<OrdersBloc, OrdersState>(
        listener: (context, state) {
          if (state is OrdersError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                backgroundColor: CustomColor.error,
                content: Text(state.message),
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is OrdersLoading || state is OrdersInitial) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is OrdersError) {
            return Center(
              child: Text(
                state.message,
                style: textStyle14(context, color: CustomColor.error),
              ),
            );
          }
          if (state is OrdersLoaded) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  OrdersSummarySection(orders: state.orders),
                  16.height,
                  Expanded(
                    child: ListView.separated(
                      itemCount: state.orders.length,
                      separatorBuilder: (_, _) => 10.height,
                      itemBuilder: (ctx, index) {
                        final order = state.orders[index];
                        return OrderCardWidget(
                          order: order,
                          onTap: () => showCustomAlertDialog(
                            ctx,
                            title: order.id,
                            content:
                                '${order.serviceTitle} for ${order.customerName}',
                            onConfirm: () {},
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
