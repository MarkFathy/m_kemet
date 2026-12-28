enum RequestApprovalStatus {
  pending,
  approved,
  rejected;

  static RequestApprovalStatus fromApiValue(String? raw) {
    final normalized = raw?.toLowerCase().trim();
    return switch (normalized) {
      'approved' || 'accepted' => RequestApprovalStatus.approved,
      'rejected' => RequestApprovalStatus.rejected,
      _ => RequestApprovalStatus.pending,
    };
  }
}
