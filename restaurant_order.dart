import 'dart:io';

//flow
// - welcome message
// - creating objects of the Food class
// - creating an object of the Drink class
// - creating an object of the Order class
// - creating an object of the Customer class
// - creating an object of the Menu class

void main() {
  //welcome message
  print('\nWelcome to ComeChop Restaurant where you taste delights!');
  print('Please follow the prompts to share your details and place your order. Enjoy your meal!',);

  //creating objects of the Food subclass
  Food breakfastCombo = Food('Breakfast Combo', 5000, 'Medium');
  Food lunchCombo = Food('Lunch Special', 5000, 'Medium');
  Food dinnerCombo = Food('Dinner Deluxe', 6000, 'Large');
  Food englishBreakfast = Food('English Breakfast', 3000, 'Medium');
  Food brunch = Food('HawaiianPizza', 2300, 'Large');
  Food naijaLunch = Food('Ewedu, Gbegeri, Amala and assorted meat', 5800, 'Large');
  Food pepperedSnails = Food('Peppered snails', 5000,'Medium','Brunch',);
  Food continentalDinner = Food('Seafood platter', 10000, 'Medium');
  var nativeRice = Food('Native Rice', 2500, 'Small', 'Lunch');
  var potato = Food('Mashed Potato and Salmon', 15000, 'Medium', 'Dinner');
  var greekSalad = Food('Greek Salad', 7500, 'Medium');

  //creating an object of the Drink subclass
  Drink coldGingerAle = Drink('Ginger Ale', 500, 'Small', true);
  Drink coldChapman = Drink('Chapman', 500, 'Medium', true);
  Drink water = Drink('Water', 400, 'Large', false);
  Drink coldSparklingWater = Drink('Sparkling Water', 800, 'Large', true);
  Drink coldSmoothie = Drink('Mixed Fruit Smoothie', 800, 'Large', true);
  Drink coffee = Drink('Coffee', 1200, 'Large', false);
  Drink freshPalmWine = Drink('Palm Wine', 1000, 'Large', true, true);
  Drink sugarCaneJuice = Drink('Sugar Cane Juice', 800, 'Large', true, false);

  //creating menu items / list from above objects
  List<MenuItem> menuItems = [
    breakfastCombo,
    lunchCombo,
    dinnerCombo,
    englishBreakfast,
    brunch,
    naijaLunch,
    pepperedSnails,
    continentalDinner,
    nativeRice,
    potato,
    greekSalad,
    coldGingerAle,
    coldChapman,
    water,
    coldSparklingWater,
    coldSmoothie,
    coffee,
    freshPalmWine,
    sugarCaneJuice,
  ];

  //starting the app to show all objects
  comeChopRestaurant(menuItems);
}

//function to show the restaurant menu and take customer orders
void comeChopRestaurant(List<MenuItem> menuItems) {
  String customerName = '';
  String phoneNumber = '';
  String emailAddress = '';
  String orderType = '';
  String reservationDate = '';
  String reservationTime = '';
  String deliveryAddress = '';

  //customer details
  int attempts = 0;

  while (attempts < 2) {
    stdout.write('\nEnter customer name: ');
    customerName = stdin.readLineSync()?.trim() ?? '';

    stdout.write('Enter your phone number: ');
    phoneNumber = stdin.readLineSync()?.trim() ?? '';

    stdout.write('Enter your email address (optional): ');
    emailAddress = stdin.readLineSync()?.trim() ?? '';

    stdout.write('Enter order type (Dine-in, Take-out, Delivery): ');
    orderType = stdin.readLineSync()?.trim() ?? '';

    stdout.write('Enter your preferred $orderType date (YYYY-MM-DD): ');
    reservationDate = stdin.readLineSync()?.trim() ?? '';

    stdout.write('Enter your preferred $orderType time (HH:MM): ');
    reservationTime = stdin.readLineSync()?.trim() ?? '';

    if (orderType.toLowerCase() == 'delivery') {
      stdout.write('Enter your delivery address: ');
      deliveryAddress = stdin.readLineSync()?.trim() ?? '';
    }

    //validation for required fields
    if (customerName.isEmpty || phoneNumber.isEmpty || orderType.isEmpty || reservationDate.isEmpty || reservationTime.isEmpty) {
      attempts++;

      print('\nError: All required fields must be filled.');

      if (attempts < 2) {
        print('Please try again. Attempts left: ${2 - attempts}');
        continue;
      } else {
        print('\nToo many failed attempts.');
        print('Thank you for visiting ComeChop Restaurant! We hope to see you again soon!');
        return;
      }
    }
    break;
  }

  //Order object before customer can add items
  Order customerOrder = Order(
    customerName,
    [],
    0,
    orderType,
    phoneNumber,
    emailAddress,
    reservationDate,
    reservationTime,
    deliveryAddress,
  );

  bool viewedMenu = false;
  int menuViewAttempts = 0;

  while (true) {
    print('\n========== HOW TO ORDER ==========');
    print('1. View Menu');
    print('2. Add Item');
    print('3. Remove Item');
    print('4. Print Bill');
    print('5. Exit');

    stdout.write('Select an option (1-5): ');
    String input = stdin.readLineSync()?.trim() ?? '';
    int? choice = int.tryParse(input);

    //wrong option entered
    if (choice == null || choice < 1 || choice > 5) {
      print('Invalid choice. Please try again.');
      continue;
    }

    //view menu
    if (choice == 1) {
      viewedMenu = true;

      print('\n========= MENU =========');

      for (int i = 0; i < menuItems.length; i++) {
        print('\nItem ${i + 1}');
        menuItems[i].displayItem();
      }
    }

    //exit app
    else if (choice == 5) {
      int attempts = 0;

      while (attempts < 1) {
        stdout.write('Would you like to leave a review? [Y/N]: ');
        String reviewChoice = stdin.readLineSync()?.trim().toUpperCase() ?? '';

        if (reviewChoice == 'Y') {
          stdout.write('Write a review: ');
          String feedback = stdin.readLineSync()?.trim() ?? '';

          print('\nThank you for your review: "$feedback"');
          print('Thank you for visiting ComeChop Restaurant! We hope to see you again soon!');
          return;
        } else if (reviewChoice == 'N') {
          print('Thank you for visiting ComeChop Restaurant! We hope to see you again soon!');
          return;
        } else {
          attempts++;
          print('Invalid choice. Attempts left: ${1 - attempts}');
        }
      }

      print('Too many failed attempts.');
      print('Thank you for visiting ComeChop Restaurant! We hope to see you again soon!');
      return;
    }

    //must view menu first
    else if (!viewedMenu && (choice == 2 || choice == 3 || choice == 4)) {
      menuViewAttempts++;

      print('\nPlease view the menu first before placing an order.');

      if (menuViewAttempts >= 2) {
        print('Too many failed attempts. Session ended.');
        print('Thank you for visiting ComeChop Restaurant! We hope to see you again soon!');
        return;
      }

      print('Attempts left: ${2 - menuViewAttempts}');
      continue;
    }

    //add item
    else if (choice == 2) {
      print('\n========== CURRENT ORDER =========');

      if (customerOrder.items.isEmpty) {
        print('No items added yet.');
      } else {
        for (int i = 0; i < customerOrder.items.length; i++) {
          print(
            '${i + 1}. ${customerOrder.items[i].name} - ₦${customerOrder.items[i].price}',
          );
        }
        print('\nCurrent Total: ₦${customerOrder.total}');
      }

      print('=================================');

      //restaurant menu
      print('\n--------- MENU LIST ---------');

      for (int i = 0; i < menuItems.length; i++) {
        print('${i + 1}. ${menuItems[i].name} - ₦${menuItems[i].price}');
      }

      print('\nEnter the menu item number to add.');
      print('Enter 0 to cancel.');

      stdout.write('Your choice: ');

      int? itemChoice = int.tryParse(stdin.readLineSync()?.trim() ?? '');

      //cancel
      if (itemChoice == 0) {
        print('\nReturning to main menu...');
        continue;
      }

      //invalid option
      if (itemChoice == null || itemChoice < 1 || itemChoice > menuItems.length) {
        print('Invalid item choice. Please try again.');
        continue;
      }

      //adding item
      MenuItem selectedItem = menuItems[itemChoice - 1];

      customerOrder.addItem(selectedItem);

      print('${selectedItem.name} added to your order.');
      print('Current total: ₦${customerOrder.total}');
    }

    //remove item
    else if (choice == 3) {
      //check if empty
      if (customerOrder.items.isEmpty) {
        print('\nNo items in your order to remove.');
        continue;
      }

      //show current order
      print('\n========== CURRENT ORDER =========');

      for (int i = 0; i < customerOrder.items.length; i++) {
        print('${i + 1}. ${customerOrder.items[i].name} - ₦${customerOrder.items[i].price}');
      }

      print('\nCurrent Total: ₦${customerOrder.total}');
      print('=================================');

      print('\nEnter item number to remove.');
      print('Enter 0 to cancel.');

      stdout.write('Your choice: ');

      int? removeChoice = int.tryParse(stdin.readLineSync()?.trim() ?? '');

      //cancel
      if (removeChoice == 0) {
        print('Returning to main menu...');
        continue;
      }

      //invalid option
      if (removeChoice == null || removeChoice < 1 || removeChoice > customerOrder.items.length) {
        print('Invalid item number.');
        continue;
      }

      //remove selected item
      MenuItem removedItem = customerOrder.items[removeChoice - 1];
      customerOrder.items.removeAt(removeChoice - 1);
      customerOrder.totalAmount = customerOrder.total - removedItem.price;

      print('\n${removedItem.name} removed successfully.');
      print('Updated Total: ₦${customerOrder.total}');
    }

    //print bill
    else if (choice == 4) {
      if (customerOrder.items.isEmpty) {
        print(
          '\nNo items ordered. Looking forward to your future orders!',
        );
        continue;
      }

      print('\nGenerating your bill...');

      for (int i = 0; i < customerOrder.items.length; i++) {
        print('${i + 1}. ${customerOrder.items[i].name} - ₦${customerOrder.items[i].price}');
      }

      print('\nTotal: ₦${customerOrder.total}');
      print('================');

      stdout.write('\nWould you like to proceed to payment? [Y/N]: ');

      String confirmPayment = stdin.readLineSync()?.trim().toUpperCase() ?? '';

      if (confirmPayment == 'N') {
        print('Returning to main menu...');
        continue;
      }

      if (confirmPayment != 'Y') {
        print('Invalid choice.');
        continue;
      }

      customerOrder.printBill();

      //survey/review after payment
      stdout.write('\nWould you like to complete a short survey or leave a review? [Y/N]: ');

      String feedbackChoice = stdin.readLineSync()?.trim().toUpperCase() ?? '';

      if (feedbackChoice == 'Y') {
        print('\nSelect your preference:');
        print('1. Take a short survey');
        print('2. Leave a review');

        stdout.write('Enter your choice (1 or 2): ');

        int? feedbackPreference = int.tryParse(stdin.readLineSync()?.trim() ?? '');

        //survey
        if (feedbackPreference == 1) {
          print('\n======= CUSTOMER SURVEY =======');

          print('\nI. How would you rate our service?');
          print('1. Excellent');
          print('2. Good');
          print('3. Average');
          print('4. Poor');

          stdout.write('Your answer: ');
          String serviceAnswer = stdin.readLineSync()?.trim() ?? '';

          print('\nII. How satisfied are you with the food quality?');
          print('1. Very Satisfied');
          print('2. Satisfied');
          print('3. Neutral');
          print('4. Dissatisfied');

          stdout.write('Your answer: ');
          String foodAnswer = stdin.readLineSync()?.trim() ?? '';

          print('\nIII. Would you recommend us to others?');
          print('1. Yes');
          print('2. Maybe');
          print('3. No');

          stdout.write('Your answer: ');
          String recommendationAnswer = stdin.readLineSync()?.trim() ?? '';

          print('\nIV. On a scale of 1 to 5, how would you rate your overall experience?');

          print('1. Very Poor');
          print('2. Poor');
          print('3. Average');
          print('4. Good');
          print('5. Excellent');

          stdout.write('Your answer: ');
          String rating = stdin.readLineSync()?.trim() ?? '';


          // service answer mapping
          if (serviceAnswer == '1') {
            serviceAnswer = 'Excellent';
          } else if (serviceAnswer == '2') {
            serviceAnswer = 'Good';
          } else if (serviceAnswer == '3') {
            serviceAnswer = 'Average';
          } else if (serviceAnswer == '4') {
            serviceAnswer = 'Poor';
          } else {
            serviceAnswer = 'Invalid response';
          }

          // food answer mapping
          if (foodAnswer == '1') {
            foodAnswer = 'Very Satisfied';
          } else if (foodAnswer == '2') {
            foodAnswer = 'Satisfied';
          } else if (foodAnswer == '3') {
            foodAnswer = 'Neutral';
          } else if (foodAnswer == '4') {
            foodAnswer = 'Dissatisfied';
          } else {
            foodAnswer = 'Invalid response';
          }

          // recommendation mapping
          if (recommendationAnswer == '1') {
            recommendationAnswer = 'Yes';
          } else if (recommendationAnswer == '2') {
            recommendationAnswer = 'Maybe';
          } else if (recommendationAnswer == '3') {
            recommendationAnswer = 'No';
          } else {
            recommendationAnswer = 'Invalid response';
          }

          // rating mapping
          String ratingMeaning = '';

          if (rating == '1') {
            ratingMeaning = 'Very Poor';
          } else if (rating == '2') {
            ratingMeaning = 'Poor';
          } else if (rating == '3') {
            ratingMeaning = 'Average';
          } else if (rating == '4') {
            ratingMeaning = 'Good';
          } else if (rating == '5') {
            ratingMeaning = 'Excellent';
          } else {
            ratingMeaning = 'Invalid response';
          }

          //feedback summary printing

          print('\nThank you for completing the survey!');
          print('Your feedback helps us improve.');

          print('Service Response: $serviceAnswer');
          print('Food Quality Response: $foodAnswer');
          print('Recommendation Response: $recommendationAnswer');
          print('Rating: $rating/5 ($ratingMeaning)');
        }

        //review
        else if (feedbackPreference == 2) {
          stdout.write('Leave a review: ');
          String review = stdin.readLineSync()?.trim() ?? '';

          print('\nThank you for your review: $review');
        }

        else {
          print('Invalid option selected.');
        }
      }

      else if (feedbackChoice == 'N') {
        print('Thank you for your patronage!');
      }

      else {
        print('Invalid choice.');
      }

      print(
        '\nThank you for visiting ComeChop Restaurant! We hope to see you again soon!',
      );

      //session ends after payment/review
      exit(0);
    }
  }
}

//Superclass
class MenuItem {
  String _name;
  double _price;
  String _category;

  //constructor
  MenuItem(this._name, this._price, this._category);

  //getters
  String get name => _name;
  double get price => _price;
  String get category => _category;

  //method
  void displayItem() {
    print('Dish Name: $_name');
    print('Category: $_category');
    print('Price: ₦$_price');
  }
}

//Food subclass
class Food extends MenuItem {
  String portionSize;
  String? mealType;

  Food(
    String name,
    double price,
    this.portionSize, [
    this.mealType,
  ]) : super(name, price, 'Food');

  @override
  void displayItem() {
    super.displayItem();

    print('Portion size: $portionSize');

    if (mealType != null) {
      print('Meal type: $mealType');
    }
  }
}

//Drink subclass
class Drink extends MenuItem {
  String size;
  bool isCold;
  bool? isFresh;

  Drink(
    String name,
    double price,
    this.size,
    this.isCold, [
    this.isFresh,
  ]) : super(name, price, 'Drink');

  @override
  void displayItem() {
    super.displayItem();
    print('Drink size: $size');
  }

  //drink details
  void displayDrinkDetails() {
    displayItem();

    if (isCold == true) {
      print("Drink's temperature: Cold");
    } else {
      print("Drink's temperature: Hot");
    }

    if (name == 'Palm Wine' && isFresh != null) {
      if (isFresh == true) {
        print('Freshly tapped today');
      } else {
        print('Tapped more than 24 hours ago');
      }
    }
  }
}

//Order class
class Order {
  String _customerName;
  List<MenuItem> _items;
  double _total;

  String _orderType;
  String _phoneNumber;
  String _emailAddress;
  String _reservationDate;
  String _reservationTime;
  String _deliveryAddress;

  static int _counter = 1;

  int _orderId = 0;
  int _receiptId = 0;

  //constructor
  Order(
    this._customerName,
    this._items,
    this._total,
    this._orderType,
    this._phoneNumber,
    this._emailAddress,
    this._reservationDate,
    this._reservationTime,
    this._deliveryAddress,
  ) {
    _orderId = _counter++;
    _receiptId = _orderId + 1000;
  }

  //getters
  String get customerName => _customerName;
  List<MenuItem> get items => _items;
  double get total => _total;
  String get orderType => _orderType;
  int get orderId => _orderId;
  String get phoneNumber => _phoneNumber;
  String get emailAddress => _emailAddress;
  String get reservationDate => _reservationDate;
  String get reservationTime => _reservationTime;
  int get receiptId => _receiptId;
  String get deliveryAddress => _deliveryAddress;

  //setter
  set totalAmount(double newTotal) => _total = newTotal;

  //add item
  void addItem(MenuItem customerItem) {
    _items.add(customerItem);
    _total += customerItem.price;
  }

  //remove item
  void removeItem(String nameOfRemovedItem) {
    if (_items.isEmpty) {
      print('Error: No items in your order to remove. Please add items first.');
      return;
    }

    for (int i = 0; i < _items.length; i++) {
      if (_items[i].name.toLowerCase() == nameOfRemovedItem.toLowerCase()) {
        _total -= _items[i].price;
        _items.removeAt(i);

        print('$nameOfRemovedItem removed successfully');
        return;
      }
    }

    print('Error: Item not found in your order.');
  }

  //print bill
  void printBill() {
    if (_items.isEmpty) {
      print('No items ordered.');
      return;
    }

    DateTime now = DateTime.now();

    print("\nThank you for your order! Here's your final bill");

    print('Order ID: $_orderId');
    print('Customer: $_customerName');
    print('Phone: $_phoneNumber');

    if (_emailAddress.isNotEmpty) {
      print('Email: $_emailAddress');
    }

    print('Order Type: $_orderType');
    print('Reservation: $_reservationDate at $_reservationTime');

    if (_orderType.toLowerCase() == 'delivery') {
      print('Delivery Address: $_deliveryAddress');
    }

    print('Date: ${now.day}/${now.month}/${now.year}');
    print(
      'Time: ${now.hour}:${now.minute.toString().padLeft(2, '0')}',
    );

    print('\nItems ordered:\n');

    for (MenuItem customerItem in _items) {
      if (customerItem is Drink) {
        customerItem.displayDrinkDetails();
      } else {
        customerItem.displayItem();
      }

      print('---------------');
    }

    print('Total amount due: ₦$_total');
    print('Please proceed to payment.');

    //payment method
    stdout.write('Select payment method (Cash, Card, E-wallet): ');

    String paymentMethod = stdin.readLineSync()?.trim().toUpperCase() ?? '';

    //validation
    if (paymentMethod != 'CASH' && paymentMethod != 'CARD' && paymentMethod != 'E-WALLET') {
      print('Invalid payment method. Please try again.');
      return;
    }

    print('\nPayment received via $paymentMethod!');
    print('Your $_orderType reservation is confirmed for $_reservationDate at $_reservationTime.');

    print('Generating receipt...');

    print('\n========= RECEIPT =========');
    print('ComeChop Restaurant - Taste Delights!');
    print('Lagos, Nigeria | Phone: +234 123 4567');

    print('Receipt ID: $_receiptId');

    print('\nCustomer name: $_customerName');
    print('Phone number: $_phoneNumber');

    if (_emailAddress.isNotEmpty) {
      print('Email address: $_emailAddress');
    }

    print('Order type: $_orderType');
    print('Reservation date: $_reservationDate');
    print('Reservation time: $_reservationTime');

    if (_orderType.toLowerCase() == 'delivery') {
      print('Delivery address: $_deliveryAddress');
    }

    print('-- -- -- -- -- -- -- -- -- -- -- --');

    print('\nItems ordered:');

    for (MenuItem customerItem in _items) {
      if (customerItem is Drink) {
        customerItem.displayDrinkDetails();
      } else {
        customerItem.displayItem();
      }

      print('---------------');
    }

    print('Total paid: ₦$_total');
    print('Payment method: $paymentMethod');

    print('\nYour cashier was John Doe.');

    print(
      'Date: ${now.day}/${now.month}/${now.year}  Time: ${now.hour}:${now.minute.toString().padLeft(2, '0')}',
    );
  }
}