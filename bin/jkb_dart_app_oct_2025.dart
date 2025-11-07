import 'dart:io';

void main(List<String> arguments) {
  var a1 = 'A1';
  final a2 = 'A2';

  String name = 'Aditya';
  bool isPresent = true;
  int age = 20;
  double percentage = 98.4;
  dynamic a3 = 'A3';

  List<int> number = [1, 2, 3];
  Set<int> unique = {1, 2, 3};

  Map map = {'key1': 1};

  List<String> menu = [
    'Chesse Pizza',
    'Veggie Pizza',
    'Paneer Pizza',
    'Corn Pizza',
  ];

  Map menuMap = {
    'Chesse Pizza': 400,
    'Veggie Pizza': 500,
    'Paneer Pizza': 600,
    'Corn Pizza': 550,
  };

  print enter your account number ?
  123
  enter your pin ?
  4567
  1. Deposit ?
  2. Widraw ?
  Quantity ?
  100
  Account balance is 100

  List<Map<String, dynamic>> menuList = [
    {'name': 'Chesse Pizza', 'price': 400.00, 'currency': '₹', 'quantity': 0},
    {'name': 'Veggie Pizza', 'price': 500.00, 'currency': '₹', 'quantity': 0},
    {'name': 'Paneer Pizza', 'price': 600.00, 'currency': '₹', 'quantity': 0},
    {'name': 'Garlic Bread', 'price': 200.00, 'currency': '₹', 'quantity': 0},
    {'name': 'Soft Drink', 'price': 100.00, 'currency': '₹', 'quantity': 0},
    {'name': 'Burger', 'price': 200.00, 'currency': '₹', 'quantity': 0},
    {'name': 'Pasta', 'price': 300.00, 'currency': '₹', 'quantity': 0},
    {'name': 'Pav Bhaji', 'price': 250.00, 'currency': '₹', 'quantity': 0},
    {'name': 'Medu Wada', 'price': 150.00, 'currency': '₹', 'quantity': 0},
    {'name': 'Dosa', 'price': 200.00, 'currency': '₹', 'quantity': 0},
  ];

  printMenu(menuList);

  while (true) {
    String? input = stdin.readLineSync();
    if (input != null) {
      print('user input : $input');
      int? inputInt = int.tryParse(input);
      if (inputInt != null) {
        if (inputInt >= 0) {
          // add menu
          int previousQuantity = menuList[inputInt]['quantity'];
          menuList[inputInt].addAll({'quantity': previousQuantity + 1});
        } else {
          // remove menu
          int positiveInput = inputInt.abs();
          int previousQuantity = menuList[positiveInput]['quantity'];
          menuList[positiveInput].addAll({
            'quantity': (previousQuantity > 0) ? (previousQuantity - 1) : 0,
          });
        }
      }
    }
    printMenu(menuList);
  }
}

// Black:   \x1B[30m
// Red:     \x1B[31m
// Green:   \x1B[32m
// Yellow:  \x1B[33m
// Blue:    \x1B[34m
// Magenta: \x1B[35m
// Cyan:    \x1B[36m
// White:   \x1B[37m
// Reset:   \x1B[0m

void printMenu(List<Map<String, dynamic>> menuList) {
  print("\x1B[2J\x1B[0;0H");
  print(''.padRight(60, '-'));
  printGreen('JKB Bhojnalay 🍕'.padLeft(40));
  print(''.padRight(60, '-'));

  double totalPrice = 0;

  for (int i = 0; i < menuList.length; i++) {
    int number = i;
    String name = menuList[i]['name'];
    String currency = menuList[i]['currency'];
    double price = menuList[i]['price'];
    int quantity = menuList[i]['quantity'];
    String quantityString = quantity > 0 ? 'x$quantity' : '';
    String numberName = "$number $name".padRight(50);
    print("$numberName - $currency$price  $quantityString");

    totalPrice = totalPrice + (price * quantity);
  }
  print(''.padRight(60, '-'));
  print('₹$totalPrice'.padLeft(60));
}

void printGreen(String input) {
  print('\x1B[32m$input\x1B[0m');
}

// ------------------------------------------------------------
//                         JKB Bhojnalay 🍕
// ------------------------------------------------------------
// 0 Chesse Pizza                                     - ₹400.0
// 1 Veggie Pizza                                     - ₹500.0
// 2 Paneer Pizza                                     - ₹600.0
// 3 Garlic Bread                                     - ₹200.0
// 4 Soft Drink                                       - ₹100.0
// 5 Burger                                           - ₹200.0
// 6 Pasta                                            - ₹300.0
// 7 Pav Bhaji                                        - ₹250.0
// 8 Medu Wada                                        - ₹150.0
// 9 Dosa                                             - ₹200.0

// 1 Veggie Pizza                                x 10 - ₹5000.0
// 1 Veggie Pizza                                x 10 - ₹5000.0
// 1 Veggie Pizza                                x 10 - ₹5000.0
// 1 Veggie Pizza                                x 10 - ₹5000.0
//                                              ----------------
//                                                     ₹50000.0
