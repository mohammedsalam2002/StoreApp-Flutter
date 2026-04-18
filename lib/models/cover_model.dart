class CoverModel {

  final String image;
  final String name;

  CoverModel({required this.name,required this.image});

  static List<CoverModel> covers = [
    CoverModel(name: "Black Colocation", image: 'assest/cover/cover1.png'),
    CoverModel(name: "HAY BY HAKEM", image: 'assest/cover/cover2.png'),
    CoverModel(name: "WHITE COLOCTION", image: 'assest/cover/cover3.png'),
  ];
}
