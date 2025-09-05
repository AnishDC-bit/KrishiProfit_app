class Scheme {
  final String title;
  final String description;
  final String url;

  Scheme({required this.title, required this.description, required this.url});
}

List<Scheme> schemes = [
  Scheme(
    title: "PM Kisan Samman Nidhi",
    description: "₹6,000 annual income support for farmers.",
    url: "https://pmkisan.gov.in",
  ),
  Scheme(
    title: "Kisan Credit Card",
    description: "Provides credit facilities for farmers.",
    url: "https://www.myscheme.gov.in",
  ),
  Scheme(
    title: "Pradhan Mantri Fasal Bima Yojana",
    description: "Crop insurance scheme for farmers.",
    url: "https://pmfby.gov.in",
  ),
];
