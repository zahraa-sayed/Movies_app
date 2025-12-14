class OnBoardingModel {
  final String image;
  final String title;
  final String? description;
  final bool isLast;

  OnBoardingModel({
    required this.image,
    required this.title,
    this.description,
    this.isLast = false,
  });
}
