import 'package:catalogat_app/core/dependencies.dart';
import 'package:catalogat_app/data/models/models.dart';

part 'products_bulk_model.g.dart';

@JsonSerializable()
class ProductsBulkModel {
  List<AddProductParams> products;

  ProductsBulkModel({required this.products});

  factory ProductsBulkModel.fromJson(Map<String, dynamic> json) =>
      _$ProductsBulkModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductsBulkModelToJson(this);
}