class Doctor {
  final String name;
  final String specialty;
  final String location;
  final double rating;
  final int reviews;
  final String? imageUrl;
  final bool onlineConsultation;
  final bool acceptsInsurance;

  const Doctor({
    required this.name,
    required this.specialty,
    required this.location,
    required this.rating,
    required this.reviews,
    this.imageUrl,
    this.onlineConsultation = true,
    this.acceptsInsurance = true,
  });
}
