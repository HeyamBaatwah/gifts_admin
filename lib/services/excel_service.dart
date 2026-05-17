import 'dart:typed_data';
import 'package:excel/excel.dart';
import 'package:gift_admin/models/database_methods.dart';

class ExcelService {
  Future<void> importProductsFromExcelBytes(Uint8List bytes) async {
    var excel = Excel.decodeBytes(bytes);

    for (var table in excel.tables.keys) {
      var sheet = excel.tables[table];

      if (sheet == null) continue;

      for (var row in sheet.rows.skip(1)) {
        Map<String, dynamic> productInfo = {
          "name": row[0]?.value.toString() ?? "",
          "category": row[1]?.value.toString() ?? "",
          "price": row[2]?.value.toString() ?? "",
          "image": row[3]?.value.toString() ?? "",
        };

        await DatabaseMethods().addProduct(productInfo);
      }
    }
  }
}