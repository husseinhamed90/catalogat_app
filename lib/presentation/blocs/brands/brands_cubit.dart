import 'dart:io';

import 'package:catalogat_app/core/services/excel_service.dart';
import 'package:image_picker/image_picker.dart';
import 'package:catalogat_app/core/dependencies.dart';
import 'package:catalogat_app/data/models/models.dart';
import 'package:catalogat_app/domain/entities/entities.dart';
import 'package:catalogat_app/domain/use_cases/use_cases.dart';

part 'brands_state.dart';

class BrandsCubit extends Cubit<BrandsState> {
  BrandsCubit(this._addBrandUseCase, this._deleteBrandUseCase, this._updateBrandUseCase, this._fetchBrandsUseCase, this._addProductUseCase,this._addBulkOfProductsUseCase, this._updateProductUseCase, this._deleteProductUseCase, this._uploadFileToStorageUseCase, this._reorderBrandProductsUseCase, this._generateBrandProductsPdfFileUseCase, this._deleteBrandWithProductsUseCase) : super(BrandsState());

  final AddBrandUseCase _addBrandUseCase;
  final DeleteBrandUseCase _deleteBrandUseCase;
  final UpdateBrandUseCase _updateBrandUseCase;
  final FetchBrandsUseCase _fetchBrandsUseCase;
  final AddProductUseCase _addProductUseCase;
  final UpdateProductUseCase _updateProductUseCase;
  final DeleteProductUseCase _deleteProductUseCase;
  final AddBulkOfProductsUseCase _addBulkOfProductsUseCase;
  final UploadFileToStorageUseCase _uploadFileToStorageUseCase;
  final ReorderBrandProductsUseCase _reorderBrandProductsUseCase;
  final DeleteBrandWithProductsUseCase _deleteBrandWithProductsUseCase;
  final GenerateBrandProductsPdfFileUseCase _generateBrandProductsPdfFileUseCase;


  Future<void> getBrands([bool loading = true]) async {
    if (loading) emit(state.copyWith(brandsResource: Resource.loading()));
    final resource = await _fetchBrandsUseCase.call();
    emit(state.copyWith(brandsResource: resource));
  }

  Future<bool> getBrandProductsPdf(BrandEntity brand) async {
    emit(state.copyWith(generatePdfFileResource: Resource.loading()));
    final resource = await _generateBrandProductsPdfFileUseCase(brand);
    emit(state.copyWith(generatePdfFileResource: resource));
    return resource.isSuccess;
  }


  Future<(bool,String?)> addBrand({required AddBrandParams requestModel}) async {
    emit(state.copyWith(addBrandResource: Resource.loading()));
    if (state.excelFile != null) {
      final Resource<String>? uploadFileResource = await _uploadFileToStorageUseCase(
        state.excelFile?.path ?? "",
      );
      if (uploadFileResource != null && uploadFileResource.isSuccess) {
        requestModel = requestModel.copyWith(logo: uploadFileResource.data);
      }
    }
    final resource = await _addBrandUseCase(requestModel);
    emit(state.copyWith(addBrandResource: resource));
    return (resource.isSuccess, resource.message);
  }

  Future<(bool,String?)> updateBrand(UpdateBrandParams updateBrandParams) async {
    emit(state.copyWith(updateBrandResource: Resource.loading()));
    if (state.excelFile != null) {
      final Resource<String>? uploadFileResource = await _uploadFileToStorageUseCase(
        state.excelFile?.path ?? "",
      );
      if (uploadFileResource != null && uploadFileResource.isSuccess) {
        updateBrandParams = updateBrandParams.copyWith(imageUrl: uploadFileResource.data);
      }
    }
    final resource = await _updateBrandUseCase(updateBrandParams);
    emit(state.copyWith(updateBrandResource: resource));
    return (resource.isSuccess, resource.message);
  }

  Future<(bool,String?)> deleteBrand(String brandId) async {
    final brands = state.brandsResource.data;
    final updatedBrands = brands?.where((brand) => brand.id != brandId).toList();
    emit(state.copyWith(
        deleteBrandResource: Resource.loading(),
        brandsResource: Resource.success(updatedBrands ?? []),
    ));
    final resource = await _deleteBrandUseCase(brandId);
    if (resource.isSuccess) {
      emit(state.copyWith(deleteBrandResource: resource));
    } else {
      emit(state.copyWith(
          deleteBrandResource: resource,
          brandsResource: Resource.success(brands ?? []),
      ));
    }
    return (resource.isSuccess, resource.message ?? "Failed to delete brand");
  }

  Future<(bool,String?)> deleteBrandWithProducts(String brandId) async {
    final brands = state.brandsResource.data;
    final updatedBrands = brands?.where((brand) => brand.id != brandId).toList();
    emit(state.copyWith(
      deleteBrandResource: Resource.loading(),
        brandsResource: Resource.success(updatedBrands ?? []),
    ));
    final resource = await _deleteBrandWithProductsUseCase(brandId);
    if (resource.isSuccess) {
      emit(state.copyWith(deleteBrandResource: resource));
    } else {
      emit(state.copyWith(
        deleteBrandResource: resource,
        brandsResource: Resource.success(brands ?? []),
      ));
    }
    return (resource.isSuccess, resource.message ?? "Failed to delete brand with products");
  }

  void setFileImage(XFile? file) {
    emit(state.copyWith(excelFile: Optional(file)));
  }

  void selectedBrand(BrandEntity? currentBrand) {
    emit(state.copyWith(selectedBrand: Optional(currentBrand)));
  }

  Future<(bool,String)> addProduct({required AddProductParams addProductParams}) async {
    emit(state.copyWith(addProductResource: Resource.loading()));
    if (state.excelFile != null) {
      final Resource<String>? uploadFileResource = await _uploadFileToStorageUseCase(
        state.excelFile?.path ?? "",
      );
      if (uploadFileResource != null && uploadFileResource.isSuccess) {
        addProductParams = addProductParams.copyWith(productImage: uploadFileResource.data);
      }
    }
    final Resource<ProductEntity> addProductResource = await _addProductUseCase(addProductParams);
    emit(state.copyWith(addProductResource: addProductResource));
    return (addProductResource.isSuccess, addProductResource.message ?? "Failed to add product");
  }

  Future<(bool,String?)> updateProduct({required UpdateProductParams updateProductParams}) async {
    emit(state.copyWith(updateProductResource: Resource.loading()));
    if (state.excelFile != null) {
      final Resource<String>? uploadFileResource = await _uploadFileToStorageUseCase(
        state.excelFile?.path ?? "",
      );
      if (uploadFileResource != null && uploadFileResource.isSuccess) {
        updateProductParams = updateProductParams.copyWith(imageUrl: uploadFileResource.data);
      }
    }
    final Resource<ProductEntity> updateProductResource = await _updateProductUseCase(updateProductParams);
    emit(state.copyWith(updateProductResource: updateProductResource));
    return (updateProductResource.isSuccess, updateProductResource.message);
  }

  Future<(bool,String?)> deleteProduct({required String productId,required String currentBrandId}) async {
    final brands = state.brandsResource.data;
    final updatedBrands = brands?.map((brand) {
      if (brand.id == currentBrandId) {
        return brand.copyWith(products: brand.products.where((product) => product.id != productId).toList());
      }
      return brand;
    }).toList();
    emit(state.copyWith(
        deleteProductResource: Resource.success(true),
        brandsResource: Resource.success(updatedBrands ?? []),
    ));
    final Resource<bool> deleteProductResource = await _deleteProductUseCase(productId);
    if(!deleteProductResource.isSuccess) {
      emit(state.copyWith(
        deleteProductResource: Resource.failure(deleteProductResource.message ?? ""),
        brandsResource: Resource.success(brands ?? []),
      ));
    }
    return (deleteProductResource.isSuccess, deleteProductResource.message);
  }

  void resetState() {
    emit(state.copyWith(
      excelFile: Optional(null),
      selectedBrand: Optional(null),
    ));
  }

  void setProductName(String name) {
    emit(state.copyWith(productName: name));
  }

  void setProductPrice1(String price) {
    emit(state.copyWith(productPrice1: price));
  }

  void setProductPrice2(String price) {
    emit(state.copyWith(productPrice2: price));
  }

  void setProductCode(String value) {
    emit(state.copyWith(productCode: value));
  }

  bool checkIfBrandNameExists(String brand) {
    final brands = state.brandsResource.data?.where((brandEntity) => brandEntity.name == brand);
    return brands != null && brands.isNotEmpty;
  }

  void reorderBrandProducts(List<ProductEntity> products, String brandId) async{
    Resource<List<BrandEntity>> brandsResource = state.brandsResource;
    emit(state.copyWith(
        brandsResource: Resource.success(state.brandsResource.data?.map((brand) {
          if (brand.id == brandId) {
            return brand.copyWith(products: products);
          }
          return brand;
        }).toList() ?? []),
    ));
    final resource = await _reorderBrandProductsUseCase(products.map((product) => OrderedProduct(
      id: product.id ?? "",
      position: product.position ?? 0
    )).toList());
    if (!resource.isSuccess) {
      emit(state.copyWith(brandsResource: brandsResource));
    }
  }

  Future<(bool,String)> addBulkOfProducts(double discountPercent) async {
    emit(state.copyWith(addBulkOfProductsResource: Resource.loading()));
    List<AddProductParams> products = await readProductsFromExcel(state.excelFile?.path);
    List<AddProductParams> updatedProducts = products.map((AddProductParams product) {
      double discount = product.price1 != null ? product.price1! * (discountPercent / 100) : 0;
      double price2 = product.price1 != null ? product.price1! - discount : 0;
      return product.copyWith(
        brandId: state.selectedBrand?.id,
        price2: price2,
      );
    }).toList();
    final resource = await _addBulkOfProductsUseCase(updatedProducts);
    emit(state.copyWith(addBulkOfProductsResource: resource));
    return (resource.isSuccess, resource.message ?? "Failed to add products");
  }

}
