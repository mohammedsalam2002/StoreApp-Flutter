class ProductModels {
  
  final String image;
  final String name;
  final double price;
  final String description;

  ProductModels({
    required this.image,
    required this.name,
    required this.price,
    required this.description,

  });


  static List<ProductModels> products = [    // نضع ال ستاتيك حتى نستطيع الوصول اليه من ملف اخر 
  ProductModels(
    image: 'assest/product/product1.png', 
    name: 'October', 
    price: 100.40, 
    description: 'reversible angora cardigan'
    ),
    ProductModels(
    image: 'assest/product/product2.png', 
    name: 'Novmper', 
    price: 200.0, 
    description: 'reversible angora cardigan reversible angora cardigan'
    ),
    ProductModels(
    image: 'assest/product/product3.png', 
    name: 'October', 
    price: 200.0, 
    description: 'mmmmmmm'
    ),
    ProductModels(
    image: 'assest/product/product4.png', 
    name: 'October', 
    price: 400.0, 
    description: 'uuuuuuuuuuuuuu'
    ),
    ProductModels(
    image: 'assest/product/product5.png', 
    name: 'October', 
    price: 50.0, 
    description: 'reversible angora cardigan'
    ),
    ProductModels(
    image: 'assest/product/product6.png', 
    name: 'October', 
    price: 20.0, 
    description: 'reversible angora cardigan'
    ),
  ];


}


