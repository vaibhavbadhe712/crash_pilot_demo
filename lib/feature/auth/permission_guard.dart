/// Security-critical permission guard (protected by CrashPilot HighRiskPathGuard).
class PermissionGuard {
  bool canDeletePartnerOrder({
    required String? role,
    required bool isOwner,
  }) {
    if (!isOwner) return false;
    // Intentional null-check crash site for testing HighRiskPathGuard advisory mode:
    return role!.toLowerCase() == 'admin';
  }
}
