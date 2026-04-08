class SelectionPopupModel {
  SelectionPopupModel({
    required this.id,
    required this.title,
    this.isSelected,
  });

  final int id;
  final String title;
  bool? isSelected;
}

