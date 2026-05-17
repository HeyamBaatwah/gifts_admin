import 'package:cloud_firestore/cloud_firestore.dart';
class DatabaseMethods {
/// =========================
/// Products
/// =========================
// إضافة منتج
Future addProduct(Map<String, dynamic> productInfo) async {

return await FirebaseFirestore.instance
    .collection("Products")
    .add(productInfo);
}
// قيت كل المنتجات
Stream<QuerySnapshot> getProducts() {

return FirebaseFirestore.instance
    .collection("Products")
    .snapshots();
}
// حذف المنتج
Future deleteProduct(String productId) async {

return await FirebaseFirestore.instance
    .collection("Products")
    .doc(productId)
    .delete();
}
// تحديث المنتج
Future updateProduct(
String productId,
Map<String, dynamic> updateInfo,
) async {

return await FirebaseFirestore.instance
    .collection("Products")
    .doc(productId)
    .update(updateInfo);
}

/// =========================
/// Users (Customers)
/// =========================
// قيت كل المستخدمين
Stream<QuerySnapshot> getUsers() {

return FirebaseFirestore.instance
    .collection("Users")
    .snapshots();
}

/// =========================
/// Orders
/// =========================

// قيت كل الطلبات
Stream<QuerySnapshot> getOrders() {

return FirebaseFirestore.instance
    .collection("Orders")
    .snapshots();
}

// تحديث الطلبات
Future updateOrder(
String orderId,
Map<String, dynamic> updateInfo,
) async {

return await FirebaseFirestore.instance
    .collection("Orders")
    .doc(orderId)
    .update(updateInfo);
}
// قيت الطلبات اللي حالتها pending
  Stream<QuerySnapshot> getPendingOrders() {

    return FirebaseFirestore.instance
        .collection("Orders")
        .where("status", isEqualTo: "pending")
        .snapshots();
  }
}

