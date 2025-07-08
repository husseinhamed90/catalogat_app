import 'package:catalogat_app/core/dependencies.dart';

part 'delete_brand_with_products_params.g.dart';

@JsonSerializable()
class DeleteBrandWithProductsParams {
  @JsonKey(name: 'brand_to_delete')
  final String? brandId;

  DeleteBrandWithProductsParams({this.brandId});

  Map<String, dynamic> toJson() => _$DeleteBrandWithProductsParamsToJson(this);
}