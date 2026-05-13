import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:fruit/colors.dart';
import 'package:fruit/model.dart';
import 'package:fruit/product_item.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

List<String> items = [
  "assets/banners/Slider 1.png",
  "assets/banners/Slider 2.png",
  "assets/banners/Slider 3.png",
];

List<CategoryModel> category = [
  CategoryModel(name: "fruits", image: "assets/category/fruits.png"),
  CategoryModel(name: "Milk and Egg", image: "assets/category/milk.png"),
  CategoryModel(name: "Beverages", image: "assets/category/image 5.png"),
  CategoryModel(name: "laundery", image: "assets/category/laundry.png"),
  CategoryModel(name: "vegetables", image: "assets/category/grocery.png"),
];

List<ProductModel> product = [
  ProductModel(
    name: "banana",
    image: "assets/fruits/banana.png",
    price: "3.99",
    rate: "4.8",
    ratecount: "287",
  ),
  ProductModel(
    name: "orange",
    image: "assets/fruits/oranges.png",
    price: "2.99",
    rate: "4.7",
    ratecount: "287",
  ),
  ProductModel(
    name: "sweet chili",
    image: "assets/fruits/sweet chili.png",
    price: "1.99",
    rate: "4.5",
    ratecount: "287",
  ),
];

class _HomepageState extends State<Homepage> {
  final List<ProductModel> basketlist = [];

  void toggleSelection(ProductModel product) {
    setState(() {
      if (basketlist.contains(product)) {
        basketlist.remove(product);
      } else {
        basketlist.add(product);
      }
    });
  }

  bool isSelected(ProductModel product) => basketlist.contains(product);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            SvgPicture.asset("assets/icons/Vector 2.svg"),
            const SizedBox(width: 10),
            const Text("61 Hopper Street", style: TextStyle(fontSize: 19)),
            const SizedBox(width: 10),
            const Icon(Icons.keyboard_arrow_down_rounded, size: 34),
            const Spacer(),
            SvgPicture.asset("assets/icons/Vector.svg"),
          ], 
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            CarouselSlider.builder(
              itemCount: items.length,
              itemBuilder:
                  (BuildContext context, int itemIndex, int pageViewIndex) =>
                      Image.asset(items[itemIndex]),
              options: CarouselOptions(
                height: 170,
                aspectRatio: 1,
                viewportFraction: 0.6,
                autoPlay: true,
                autoPlayInterval:   const Duration(seconds: 2),
                autoPlayAnimationDuration: const Duration(milliseconds: 800),
                enlargeCenterPage: true,
                autoPlayCurve: Curves.linear,
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: List.generate(category.length, (i) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Column(
                      children: [
                        Container(
                          width: 70,
                          height: 70,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade400,
                            shape: BoxShape.circle,
                          ),
                          child: Image.asset(category[i].image, width: 70),
                        ),
                        const SizedBox(height: 15),
                        Text(
                          category[i].name,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  );
                }),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 24, 12, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "fruits",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  Text(
                    "See all",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: AppColor.primary,
                    ),
                  ),
                ],
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: List.generate(product.length, (index) {
                  final item = product[index];
                  return ProductItem(
                    image: item.image,
                    name: item.name,
                    rate: item.rate,
                    ratecount: item.ratecount,
                    price: item.price,
                    onTap: () => toggleSelection(item), 
                    iconR: isSelected(item)? Icon(Icons.remove) :Icon(Icons.add),
                      
                  );
                }),
              ),
            ),
            
            //cart Widget
            Container( 
              margin: EdgeInsets.fromLTRB(10,70,10,0),
              width: double.infinity,
              height: 70,
              decoration: BoxDecoration(
                color: AppColor.primary,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 130,
                    child:ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: basketlist.length, 
                    itemBuilder: (context,i){
                      return Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Container(
                          width: 35,
                          height: 85,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(2.0),
                            child: Image.asset(basketlist[i].image,fit: BoxFit.contain),
                          ),
                        ),
                      );
                    },
                   ),
                  ),
                  Spacer(),
                  Container(
                    width: 2,
                    height:40,
                    color: Colors.white,
                  ),
                  SizedBox(width: 10,),
                  Text(
                    "View Basket", 
                    style: TextStyle(
                    color: Colors.white, 
                    fontSize: 16, 
                    fontWeight: FontWeight.bold),
                    ),
                    SizedBox(width: 10,),
                    Badge(
                      largeSize: 13,
                      backgroundColor: Colors.red,
                      label: Text(basketlist.length.toString(),style: TextStyle(fontSize: 8),),
                      padding: const EdgeInsets.all(8.0),
                      child: SvgPicture.asset(
                        "assets/icons/Vector.svg",
                        colorFilter: const ColorFilter.mode(
                          Colors.white,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),


                  SizedBox(width: 10,)
                ],
              
              ),
            ),
        

            SizedBox(height: 4,)






          ],
        ),
      ),
    );
  }
}
