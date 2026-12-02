import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:crash_pilot_demo/core/constants/custom_color.dart';
import 'package:crash_pilot_demo/core/constants/dimension.dart';
import 'package:crash_pilot_demo/core/constants/text_style.dart';
import 'package:crash_pilot_demo/feature/profile/bloc/profile_bloc/profile_bloc.dart';
import 'package:crash_pilot_demo/feature/profile/bloc/profile_bloc/profile_event.dart';
import 'package:crash_pilot_demo/feature/profile/bloc/profile_bloc/profile_state.dart';
import 'package:crash_pilot_demo/feature/profile/widget/profile_header_widget.dart';
import 'package:crash_pilot_demo/feature/profile/widget/profile_stats_section.dart';

/// Thin orchestrator screen connecting [ProfileBloc] to atomic profile widgets.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ProfileBloc>().add(const LoadProfileEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColor.background,
      appBar: AppBar(
        backgroundColor: CustomColor.surface,
        elevation: 0,
        title: Text('Partner Profile', style: textStyle16(context)),
      ),
      body: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state is ProfileError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                backgroundColor: CustomColor.error,
                content: Text(state.message),
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is ProfileLoading || state is ProfileInitial) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is ProfileError) {
            return Center(
              child: Text(
                state.message,
                style: textStyle14(context, color: CustomColor.error),
              ),
            );
          }
          if (state is ProfileLoaded) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ProfileHeaderWidget(profile: state.profile),
                  16.height,
                  ProfileStatsSection(profile: state.profile),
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
