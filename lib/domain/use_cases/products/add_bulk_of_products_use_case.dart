import 'package:catalogat_app/data/models/models.dart';
import 'package:catalogat_app/core/helpers/resource.dart';
import 'package:catalogat_app/domain/repositories/repositories.dart';

class AddBulkOfProductsUseCase {
  final ProductsRepo _productRepository;

  AddBulkOfProductsUseCase(this._productRepository);

  Future<Resource<bool>> call(List<AddProductParams> products) async {
    return await _productRepository.addBulkOfProducts(products);
  }
}