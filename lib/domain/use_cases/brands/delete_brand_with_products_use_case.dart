import 'package:catalogat_app/core/helpers/resource.dart';
import 'package:catalogat_app/domain/entities/entities.dart';
import 'package:catalogat_app/domain/repositories/repositories.dart';

class DeleteBrandWithProductsUseCase {
  final BrandsRepo _brandsRepository;

  DeleteBrandWithProductsUseCase(this._brandsRepository);

  Future<Resource<BrandEntity>> call(String brandId) async {
    return await _brandsRepository.deleteBrandWithProducts(brandId);
  }
}