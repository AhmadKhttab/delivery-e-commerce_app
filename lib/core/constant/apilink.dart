class Applink {
  // ======== SERVER ============
  static const String servername = "http://10.0.2.2/e-commerce_app";
  // "https://agc-company.info/test_k/e-commerce_app/";

  // ======== DELIVERY ============
  static const String deliveryAuth = '$servername/delivery/auth';
  static const String signin = '$deliveryAuth/signin.php';
  static const String deliveryOrders = '$servername/delivery/orders';
  static const String accepted = '$deliveryOrders/accepted.php';
  static const String pending = '$deliveryOrders/pending.php';
  static const String archive = '$deliveryOrders/archive.php';
  static const String details = '$deliveryOrders/details.php';
  static const String approve = '$deliveryOrders/approve.php';
}
