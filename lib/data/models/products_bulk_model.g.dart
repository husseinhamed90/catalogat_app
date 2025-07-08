// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'products_bulk_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductsBulkModel _$ProductsBulkModelFromJson(Map<String, dynamic> json) =>
    ProductsBulkModel(
      products:
          (json['products'] as List<dynamic>)
              .map((e) => AddProductParams.fromJson(e as Map<String, dynamic>))
              .toList(),
    );

Map<String, dynamic> _$ProductsBulkModelToJson(ProductsBulkModel instance) =>
    <String, dynamic>{'products': instance.products};
