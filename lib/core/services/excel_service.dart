import 'dart:io';
import 'package:excel/excel.dart';
import 'package:catalogat_app/data/models/models.dart';

Future<List<AddProductParams>> readProductsFromExcel(String? filePath) async {
  if(filePath == null || filePath.isEmpty) return [];
  var bytes = File(filePath).readAsBytesSync();

  var excel = Excel.decodeBytes(bytes);

  List<AddProductParams> products = [];

  for (var table in excel.tables.keys) {
    var rows = excel.tables[table]!.rows;

    for (int i = 1; i < rows.length; i++) {
      var row = rows[i];

      String itemCode = row[0]?.value.toString() ?? '';
      String description = row[1]?.value.toString() ?? '';
      int quantity = int.tryParse(row[2]?.value.toString() ?? '0') ?? 0;
      double consumerPrice = double.tryParse(row[4]?.value.toString() ?? '0') ?? 0;
      if (itemCode.isEmpty || description.isEmpty || itemCode == "End") continue;
      products.add(AddProductParams(
        name: description,
        quantity: quantity,
        productCode: itemCode,
        price1: consumerPrice,
      ));
    }
  }
  return products;
}
