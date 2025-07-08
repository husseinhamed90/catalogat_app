import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:catalogat_app/data/models/models.dart';

part 'supabase_service.g.dart';

@RestApi()
abstract class SupabaseService {
  factory SupabaseService(Dio dio, {String baseUrl}) = _SupabaseService;

  @GET('get_brands_with_products')
  Future<ApiResult<List<BrandModel>>> getBrandsWithProducts();

  //add_brand
  @POST('add_brand')
  Future<ApiResult<BrandModel>> addBrand(@Body() AddBrandParams brandRequest);

  //delete_brand
  @POST('delete_brand')
  Future<ApiResult<BrandModel>> deleteBrand(@Body() DeleteBrandParams brandRequest);

  //delete_brand
  @POST('delete_brand_with_products')
  Future<ApiResult<BrandModel>> deleteBrandWithProducts(@Body() DeleteBrandWithProductsParams brandRequest);


  //update_brand
  @POST('update_brand')
  Future<ApiResult<BrandModel>> updateBrand(@Body() UpdateBrandParams brandRequest);


  //add_product
  @POST('add_product')
  Future<ApiResult<ProductModel>> addProduct(@Body() AddProductParams productRequest);

  //update_product
  @POST('update_product')
  Future<ApiResult<ProductModel>> updateProduct(@Body() UpdateProductParams updateProductParams);

  //update_product
  @POST('update_product_with_image_sync')
  Future<ApiResult<ProductModel>> updateProductWithImageSync(@Body() UpdateProductParams updateProductParams);

  //addBulkOfProducts
  @POST('insert_products_bulk')
  Future<ApiResult<DummyModel>> addBulkOfProducts(@Body() ProductsBulkModel productsBulkModel);

  //delete_product
  @POST('delete_product')
  Future<ApiResult<ProductModel>> deleteProduct(@Body() DeleteProductParams deleteProductParams);

  //createOrder
  @POST('create_full_order')
  Future<ApiResult<OrderModel>> createOrder(@Body() CreateOrderParams orderRequest);

  //getOrders
  @GET('get_orders')
  Future<ApiResult<List<OrderModel>>> getOrders();

  //getCustomers
  @GET('get_customers')
  Future<ApiResult<List<CustomerModel>>> getCustomers();

  //addCustomer
  @POST('add_customer')
  Future<ApiResult<CustomerModel>> addCustomer(@Body() AddCustomerParams customerRequest);

  //updateCompanyInfo
  @POST('set_company_info')
  Future<ApiResult<CompanyModel>> updateCompanyInfo(@Body() UpdateCompanyInfoParams companyRequest);

  //getCompany
  @GET('get_company_info')
  Future<ApiResult<CompanyModel>> getCompany();

  //deleteCustomers
  @POST('delete_customers')
  Future<ApiResult<DeletedItemsModel>> deleteCustomers(@Body() DeleteItemsRequest deleteItemsRequest);

  //deleteOrders
  @POST('delete_orders')
  Future<ApiResult<DeletedItemsModel>> deleteOrders(@Body() DeleteItemsRequest deleteItemsRequest);

  //batch_update_product_position
  @POST('batch_update_product_position')
  Future<ApiResult<List<OrderedProduct>>> batchUpdateProductPosition(@Body() BatchOfProductsPositionsModel updatedProductsPositionsModel);
}