class ApiConstance {
  static String userToken = '';
  static bool? lanSelected;

  static const String baseUrl = 'https://pharmazool-api.onrender.com/api/v1';
  static const int connectTimeout = 30;
  static const int receiveTimeout = 30;

  // Endpoints
  static const String addToCartEndPoint = '/user/cart';
  static const String getCartItemsEndPoint = '/user/cart';
  static const String deleteCartItemEndPoint = '/user/cart';
  static const String addToWishlistEndPoint = '/user/wishlist';
  static const String getWishlistItemsEndPoint = '/user/wishlist';
  static const String removeFromWishlistEndPoint = '/user/wishlist';
  static const String createOrderEndPoint = '/user/orders';
  static const String getOrdersEndPoint = '/user/orders';
  static const String getSingleOrderDetailesEndPoint = '/user/orders';
  static const String getOrderTrackingEndPoint = '/user/orders';
  static const String getNotificationsEndPoint = '/user/notifications';
  static const String markNotificationAsReadEndPoint = '/user/notifications';
  static const String submitReviewEndPoint = '/user/reviews';
  static const String getReviewsEndPoint = '/user/reviews';
  static const String submitComplaintsEndPoint = '/user/complaints';
  static const String getComplaintsEndPoint = '/user/complaints';
  static const String getSingleComplaintEndPoint = '/user/complaints';
  static const String searchProductEndPoint = '/public/products/search';
  static const String getFeaturedProductEndPoint = '/public/products/featured';
  static const String getSingleProductEndPoint = '/public/products';
  static const String getCategoryRelatedProductEndPoint = '/public/products';
  static const String getProductReviewEndPoint = '/public/products';
  static const String getAllCategoriesEndPoint = '/public/categories';
  static const String getProductsByCategoryIdEndPoint = '/public/categories';
  static const String searchForProductByCategoryIdEndPoint = '/public/categories';
  static const String googleLoginEndPoint = '/auth/user/google';
}
