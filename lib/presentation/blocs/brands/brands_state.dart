part of 'brands_cubit.dart';

class BrandsState extends Equatable {

  final XFile? excelFile;
  final BrandEntity? selectedBrand;
  final String productName;
  final String productPrice1;
  final String productCode;
  final String productPrice2;
  final Resource<BrandEntity> updateBrandResource;
  final Resource<BrandEntity> deleteBrandResource;
  final Resource<ProductEntity> addProductResource;
  final Resource<bool> addBulkOfProductsResource;
  final Resource<ProductEntity> updateProductResource;
  final Resource<bool> deleteProductResource;
  final Resource<List<BrandEntity>> brandsResource;
  final Resource<BrandEntity> addBrandResource;
  final Resource<List<ProductEntity>> fetchBrandProductsResource;
  final Resource<File> generatePdfFileResource;

  const BrandsState({
    this.excelFile,
    this.selectedBrand,
    this.productName = '',
    this.productCode = '',
    this.productPrice1 = '',
    this.productPrice2 = '',
    this.brandsResource = const Resource.initial(),
    this.addBrandResource = const Resource.initial(),
    this.addProductResource = const Resource.initial(),
    this.updateBrandResource = const Resource.initial(),
    this.deleteBrandResource = const Resource.initial(),
    this.deleteProductResource = const Resource.initial(),
    this.updateProductResource = const Resource.initial(),
    this.generatePdfFileResource = const Resource.initial(),
    this.addBulkOfProductsResource = const Resource.initial(),
    this.fetchBrandProductsResource = const Resource.initial(),
  });

  @override
  List<Object?> get props => [
    excelFile,
    selectedBrand,
    brandsResource,
    productName,
    productPrice1,
    productCode,
    productPrice2,
    addBrandResource,
    updateBrandResource,
    deleteBrandResource,
    addProductResource,
    updateProductResource,
    deleteProductResource,
    generatePdfFileResource,
    addBulkOfProductsResource,
    fetchBrandProductsResource,
  ];

  BrandsState copyWith({
    String? productName,
    String? productCode,
    String? productPrice1,
    String? productPrice2,
    Optional<XFile>? excelFile,
    Optional<BrandEntity>? selectedBrand,
    Resource<BrandEntity>? addBrandResource,
    Resource<BrandEntity>? updateBrandResource,
    Resource<BrandEntity>? deleteBrandResource,
    Resource<List<BrandEntity>>? brandsResource,
    Resource<ProductEntity>? addProductResource,
    Resource<ProductEntity>? updateProductResource,
    Resource<File>? generatePdfFileResource,
    Resource<bool>? deleteProductResource,
    Resource<bool>? addBulkOfProductsResource,
    Resource<List<ProductEntity>>? fetchBrandProductsResource,
  }) {
    return BrandsState(
      productCode: productCode ?? this.productCode,
      productName: productName ?? this.productName,
      productPrice1: productPrice1 ?? this.productPrice1,
      productPrice2: productPrice2 ?? this.productPrice2,
      excelFile: excelFile != null ? excelFile.value : this.excelFile,
      selectedBrand: selectedBrand != null ? selectedBrand.value : this.selectedBrand,
      brandsResource: brandsResource ?? this.brandsResource,
      addBrandResource: addBrandResource ?? this.addBrandResource,
      updateBrandResource: updateBrandResource ?? this.updateBrandResource,
      deleteBrandResource: deleteBrandResource ?? this.deleteBrandResource,
      addProductResource: addProductResource ?? this.addProductResource,
      generatePdfFileResource: generatePdfFileResource ?? this.generatePdfFileResource,
      updateProductResource: updateProductResource ?? this.updateProductResource,
      deleteProductResource: deleteProductResource ?? this.deleteProductResource,
      addBulkOfProductsResource: addBulkOfProductsResource ?? this.addBulkOfProductsResource,
      fetchBrandProductsResource: fetchBrandProductsResource ?? this.fetchBrandProductsResource,
    );
  }
}