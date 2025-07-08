// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delete_brand_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeleteBrandParams _$DeleteBrandParamsFromJson(Map<String, dynamic> json) =>
    DeleteBrandParams(
      brandId: json['brand_id'] as String?,
      brandToDelete: json['brand_to_delete'] as String?,
    );

Map<String, dynamic> _$DeleteBrandParamsToJson(DeleteBrandParams instance) =>
    <String, dynamic>{
      'brand_id': instance.brandId,
      'brand_to_delete': instance.brandToDelete,
    };
