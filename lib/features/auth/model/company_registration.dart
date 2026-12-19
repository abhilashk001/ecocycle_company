/// Approval lifecycle status for a company registration request.
enum CompanyApprovalStatus {
  pending,
  approved,
  rejected,
}

/// Detailed registration record submitted by a company for admin review.
class CompanyRegistration {
  const CompanyRegistration({
    required this.id,
    required this.companyName,
    required this.email,
    required this.phone,
    required this.registrationNumber,
    required this.address,
    required this.category,
    required this.password,
    required this.status,
    required this.submittedAt,
    this.reviewedAt,
    this.rejectionReason,
  });

  final String id;
  final String companyName;
  final String email;
  final String phone;
  final String registrationNumber;
  final String address;
  final String category;
  final String password;
  final CompanyApprovalStatus status;
  final DateTime submittedAt;
  final DateTime? reviewedAt;
  final String? rejectionReason;

  /// Returns a copy with updated approval or profile fields.
  CompanyRegistration copyWith({
    CompanyApprovalStatus? status,
    DateTime? reviewedAt,
    String? rejectionReason,
  }) {
    return CompanyRegistration(
      id: id,
      companyName: companyName,
      email: email,
      phone: phone,
      registrationNumber: registrationNumber,
      address: address,
      category: category,
      password: password,
      status: status ?? this.status,
      submittedAt: submittedAt,
      reviewedAt: reviewedAt ?? this.reviewedAt,
      rejectionReason: rejectionReason ?? this.rejectionReason,
    );
  }
}
