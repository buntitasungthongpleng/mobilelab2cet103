enum Foodpic {
  menu1(image: "assets/images/1.png"),
  menu2(image: "assets/images/2.png"),
  menu3(image: "assets/images/3.png"),
  menu4(image: "assets/images/4.png"),
  menu5(image: "assets/images/5.png"),
  menu6(image: "assets/images/6.png"),
  menu7(image: "assets/images/7.png");

  const Foodpic({required this.image});
  final String image;
}

class FoodMenu {
  String name;
  String type;
  String component;
  int price;
  Foodpic foodpic;

  FoodMenu({
    required this.name,
    required this.type,
    required this.component,
    required this.price,
    required this.foodpic,
  });
}

// ✅ Data ตัวอย่าง
List<FoodMenu> emp = [
  FoodMenu(
    name: "สุกี้ผักรวม",
    type: "ต้ม",
    component: "ไข่ไก่, เกี๊ยวกุ้ง, ปูอัด, เบคอน, ผักสด",
    price: 299,
    foodpic: Foodpic.menu1,
  ),
  FoodMenu(
    name: "สลัดผัก",
    type: "สุขภาพ",
    component: "แครอท, มะเขือเทศ, ผักรวม",
    price: 159,
    foodpic: Foodpic.menu2,
  ),
  FoodMenu(
    name: "ต้มยำกุ้ง",
    type: "ต้ม",
    component: "กุ้ง, ตะไคร้, ใบมะกรูด, เห็ด",
    price: 199,
    foodpic: Foodpic.menu3,
  ),
  FoodMenu(
    name: "สเต็กหมู",
    type: "ทอด",
    component: "หมู, พริกไทย, ผักลวก",
    price: 249,
    foodpic: Foodpic.menu4,
  ),
  FoodMenu(
    name: "แกงเขียวหวาน",
    type: "แกง",
    component: "ไก่, มะเขือ, กะทิ, พริกแกงเขียวหวาน",
    price: 179,
    foodpic: Foodpic.menu5,
  ),
  FoodMenu(
    name: "ผัดไทย",
    type: "ผัด",
    component: "เส้น, ถั่วงอก, กุ้ง, ไข่",
    price: 129,
    foodpic: Foodpic.menu6,
  ),
  FoodMenu(
    name: "ก๋วยเตี๋ยว",
    type: "น้ำ",
    component: "เส้น, ลูกชิ้น, ผัก",
    price: 99,
    foodpic: Foodpic.menu7,
  ),
];