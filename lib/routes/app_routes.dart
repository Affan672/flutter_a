class AppRoutes {
  // Nama route (untuk goNamed / pushNamed)
  static const String productsName = 'products';
  static const String productDetailName = 'product-detail';
  static const String profileName = 'profile';
  static const String dataProductName = 'data-product';
  static const String addProduct = 'add';
  static const String editProduct = 'edit';
  static const String cartName = 'cart';
  static const String registerName = 'register';
  static const String loginName = 'login';
  static const String checkoutName = 'checkout';

  // Path route (hindari hardcode di banyak tempat)
  static const String productsPath = '/products';
  static const String productDetailPath = ':id'; // nested di /products
  static const String profilePath = '/profile';
  static const String dataProductPath = '/data-product';
  static const String addProductPath = 'add';
  static const String editProductPath = 'edit/:id';
  static const String cartPath = '/cart';
  static const String registerPath = '/register';
  static const String loginPath = '/login';
  static const String checkoutPath = '/checkout';
}
