import 'package:catalogat_app/core/dependencies.dart';

part 'delete_brand_params.g.dart';

@JsonSerializable()
class DeleteBrandParams {
  @JsonKey(name: 'brand_id')
  final String? brandId;

  @JsonKey(name: 'brand_to_delete')
  final String? brandToDelete;

  DeleteBrandParams({this.brandId, this.brandToDelete});

  Map<String, dynamic> toJson() => _$DeleteBrandParamsToJson(this);
}