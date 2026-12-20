enum NamedRoutes {
  splash('/'),
  onboarding('/onboarding'),
  userTypeSelection('/userTypeSelection'),
  login('/login'),
  register('/register'),
  otpVerification('/otpVerification'),
  forgotPassword('/forgotPassword'),
  termsAndConditions('/termsAndConditions'),
  jobSeekerProfileSetup('/jobSeekerProfileSetup'),
  jobSeekerMain('/jobSeekerMain'),
  requestStatus('/requestStatus'),
  companyMain('/companyMain'),
  candidateDetail('/candidateDetail'),
  savedCandidates('/savedCandidates'),
  notifications('/notifications'),
  myContactRequests('/myContactRequests'),
  companyDetail('/companyDetail');

  final String routeName;

  const NamedRoutes(this.routeName);
}
