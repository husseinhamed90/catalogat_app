import 'package:catalogat_app/core/dependencies.dart';
import 'package:catalogat_app/data/models/models.dart';

part 'dummy_model.g.dart';

@JsonSerializable()
class DummyModel {
  DummyModel();

  factory DummyModel.fromJson(Map<String, dynamic> json) =>
      _$DummyModelFromJson(json);

  Map<String, dynamic> toJson() => _$DummyModelToJson(this);
}