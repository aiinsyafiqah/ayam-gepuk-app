class Food {

  String name;
  double price;
  String imagePath;
  String description;

Food({
  required this. name,
  required this.price,
  required this. imagePath,
  required this. description
});

String get _name => name;
double get _price => price;
String get _imagePath => imagePath;
String get _description => description;

}
