enum OrderStatus {
  pending('Pending'),
  confirmed('Confirmed'),
  processing('Processing'),
  outForDelivery('Out for Delivery'),
  delivered('Delivered'),
  cancelled('Cancelled');

  final String displayName;

  const OrderStatus(this.displayName);
}

enum PaymentMethod {
  creditCard('Credit Card'),
  debitCard('Debit Card'),
  upi('UPI'),
  wallet('Wallet'),
  netBanking('Net Banking');

  final String displayName;

  const PaymentMethod(this.displayName);
}

enum PaymentStatus {
  pending('Pending'),
  completed('Completed'),
  failed('Failed'),
  refunded('Refunded');

  final String displayName;

  const PaymentStatus(this.displayName);
}

enum UserRole {
  customer('Customer'),
  admin('Admin'),
  vendor('Vendor');

  final String displayName;

  const UserRole(this.displayName);
}

enum ProductCategory {
  vegetables('Vegetables'),
  fruits('Fruits'),
  dairy('Dairy'),
  bakery('Bakery'),
  meat('Meat'),
  seafood('Seafood'),
  pantry('Pantry'),
  snacks('Snacks'),
  beverages('Beverages');

  final String displayName;

  const ProductCategory(this.displayName);
}

enum FilterSortBy {
  relevant('Relevant'),
  priceLowToHigh('Price: Low to High'),
  priceHighToLow('Price: High to Low'),
  newest('Newest'),
  mostPopular('Most Popular');

  final String displayName;

  const FilterSortBy(this.displayName);
}

enum AddressType {
  home('Home'),
  work('Work'),
  other('Other');

  final String displayName;

  const AddressType(this.displayName);
}

enum ThemeMode {
  light('Light'),
  dark('Dark'),
  system('System');

  final String displayName;

  const ThemeMode(this.displayName);
}

enum Language {
  english('English', 'en'),
  spanish('Spanish', 'es'),
  french('French', 'fr');

  final String displayName;
  final String code;

  const Language(this.displayName, this.code);
}
