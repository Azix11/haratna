// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Haratna';

  @override
  String get welcomeTitle => 'From your corner shop to your door';

  @override
  String get welcomeBody =>
      'Pick what you need and we find the nearest grocery that has it.';

  @override
  String get start => 'Get started';

  @override
  String get loginTitle => 'Sign in';

  @override
  String get loginHeading => 'Enter your mobile number';

  @override
  String get loginBody => 'We send you a code to sign in.';

  @override
  String get phoneLabel => 'Mobile number';

  @override
  String get phoneError => 'The number must be 10 digits and start with 05';

  @override
  String get sendCode => 'Send code';

  @override
  String get codeTitle => 'Verification code';

  @override
  String get codeHeading => 'Enter the code sent to';

  @override
  String get codeLabel => 'Verification code';

  @override
  String codeDemoHint(String code) {
    return 'Demo version: no real message is sent. Enter $code';
  }

  @override
  String codeError(String code) {
    return 'That code is not correct. Try $code';
  }

  @override
  String get confirmCode => 'Confirm code';

  @override
  String get changePhone => 'Change number';

  @override
  String get addressTitle => 'Delivery address';

  @override
  String get addressHeading => 'Where should we deliver?';

  @override
  String get addressBody => 'We use your district to find the nearest grocery.';

  @override
  String get cityLabel => 'City';

  @override
  String get cityError => 'Choose a city';

  @override
  String get districtLabel => 'District';

  @override
  String get districtError => 'Choose a district';

  @override
  String get streetLabel => 'Street and house number';

  @override
  String get streetError => 'Enter the street and house number';

  @override
  String get detailsLabel => 'House description (optional)';

  @override
  String get detailsHint => 'Example: brown door, opposite the mosque';

  @override
  String get saveAddress => 'Save address';

  @override
  String get addressSaved => 'Address saved';

  @override
  String get editAddress => 'Edit address';

  @override
  String get tabHome => 'Home';

  @override
  String get tabCategories => 'Categories';

  @override
  String get tabCart => 'Cart';

  @override
  String get tabOrders => 'Orders';

  @override
  String get tabAccount => 'Account';

  @override
  String get language => 'Language';

  @override
  String get signOut => 'Sign out';

  @override
  String deliverTo(String area) {
    return 'Deliver to $area';
  }

  @override
  String get search => 'Search';

  @override
  String get searchHint => 'Search for a product';

  @override
  String get clearSearch => 'Clear search';

  @override
  String noResultsTitle(String query) {
    return 'No results for \"$query\"';
  }

  @override
  String get noResultsBody => 'Try a shorter word or a category, like fruits.';

  @override
  String get todayOffers => 'Today\'s offers';

  @override
  String get homeEssentials => 'Home essentials';

  @override
  String get allCategories => 'All';

  @override
  String price(String amount) {
    return 'SAR $amount';
  }

  @override
  String oldPrice(String price) {
    return 'Price before the offer $price';
  }

  @override
  String discount(int percent) {
    return '$percent% off';
  }

  @override
  String unitPrice(String unit, String price) {
    return '$unit for $price';
  }

  @override
  String addOne(String name) {
    return 'Add $name';
  }

  @override
  String removeOne(String name) {
    return 'Remove one $name';
  }

  @override
  String get cartEmptyTitle => 'Your cart is empty';

  @override
  String get cartEmptyBody =>
      'Add what you need and it stays here, even if you close the app.';

  @override
  String get browseProducts => 'Browse products';

  @override
  String get productsTotal => 'Products total';

  @override
  String get deliveryFeeLater =>
      'You see the delivery fee before you confirm the order.';

  @override
  String get checkout => 'Checkout';

  @override
  String get checkoutTitle => 'Confirm order';

  @override
  String get nearestGrocery => 'Nearest grocery that has everything';

  @override
  String distanceMeters(int meters) {
    return '$meters m';
  }

  @override
  String distanceKilometers(String kilometers) {
    return '$kilometers km';
  }

  @override
  String distanceAway(String distance) {
    return '$distance away';
  }

  @override
  String get change => 'Change';

  @override
  String get paymentLabel => 'Payment';

  @override
  String get cashOnDelivery => 'Cash on delivery';

  @override
  String get invoiceLabel => 'Invoice';

  @override
  String get deliveryFee => 'Delivery fee';

  @override
  String get finalTotal => 'Final total';

  @override
  String get confirmOrder => 'Confirm order';

  @override
  String get noGroceryTitle => 'No grocery delivers to your district';

  @override
  String get noGroceryBody => 'Try another address and we search again.';

  @override
  String get missingTitle => 'No single grocery has everything';

  @override
  String missingBody(String grocery) {
    return '$grocery is your best match. It does not have:';
  }

  @override
  String get removeMissing => 'Remove and continue';

  @override
  String get editCart => 'Edit cart';

  @override
  String get statusReceived => 'Order received';

  @override
  String get statusPreparing => 'The grocery is preparing your order';

  @override
  String get statusOnTheWay => 'On the way';

  @override
  String get statusDelivered => 'Delivered';

  @override
  String get statusCancelled => 'Order cancelled';

  @override
  String orderNumber(int number) {
    return 'Order $number';
  }

  @override
  String dateAndTime(String date, String time) {
    return '$date, $time';
  }

  @override
  String orderSummary(int count, String total) {
    return 'Items: $count, total $total';
  }

  @override
  String lineQuantity(int quantity, String name) {
    return '$quantity × $name';
  }

  @override
  String get groceryLabel => 'Grocery';

  @override
  String get simulationNote =>
      'Demo version: the status moves on by itself in about a minute.';

  @override
  String get cancelOrder => 'Cancel order';

  @override
  String get cancelQuestion => 'Cancel this order?';

  @override
  String get cancelQuestionBody =>
      'The grocery stops preparing it and you pay nothing.';

  @override
  String get keepOrder => 'Keep order';

  @override
  String get confirmCancel => 'Yes, cancel';

  @override
  String get cancelTooLate =>
      'Your order already left the grocery, so it can\'t be cancelled.';

  @override
  String get cancelledBody =>
      'The grocery stopped preparing your order. You pay nothing.';

  @override
  String get ordersEmptyTitle => 'No orders yet';

  @override
  String get ordersEmptyBody => 'Once you order, you can track it here.';

  @override
  String get orderNotFoundTitle => 'Order not found';

  @override
  String get orderNotFoundBody =>
      'Go back to your orders and choose it from the list.';
}
