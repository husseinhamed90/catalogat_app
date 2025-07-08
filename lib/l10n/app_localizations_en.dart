// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get title_brandsAndProducts => 'Brands & Products';

  @override
  String get title_add_brand_screen => 'Add Brand';

  @override
  String get add_brand => 'Add Brand';

  @override
  String get action_viewAll => 'View All';

  @override
  String get action_edit => 'Edit';

  @override
  String get action_delete => 'Delete';

  @override
  String get label_addBrandImage => 'Add brand image';

  @override
  String get label_brandName => 'Brand Name';

  @override
  String get label_brandNameHint => 'Enter brand name';

  @override
  String get error_requiredField => 'This field is required';

  @override
  String get empty_brand_list => 'No brands available';

  @override
  String get label_addFirstBrand => 'Start to add your first brand';

  @override
  String get action_editBrand => 'Edit Brand';

  @override
  String get title_edit_brand_screen => 'Edit Brand';

  @override
  String get action_deleteBrand => 'Delete Brand';

  @override
  String get empty_product_list => 'No products available';

  @override
  String get label_addProductImage => 'Add product image';

  @override
  String get label_addExcelFile => 'Add Excel File';

  @override
  String get label_productName => 'Product Name';

  @override
  String get label_productNameHint => 'Enter product name';

  @override
  String get label_price1 => 'Price 1';

  @override
  String get label_price1Hint => 'Enter price 1';

  @override
  String get label_price2 => 'Price 2';

  @override
  String get label_price2Hint => 'Enter price 2';

  @override
  String get label_discountPercentage => 'Discount Percentage';

  @override
  String get label_discountPercentageHint => 'Enter discount percentage';

  @override
  String get label_selectBrand => 'Select Brand';

  @override
  String get label_selectBrandHint => 'Select brand';

  @override
  String get action_createProduct => 'Add Products';

  @override
  String get title_add_product_screen => 'Add Products';

  @override
  String get action_editProduct => 'Edit Product';

  @override
  String get title_edit_product_screen => 'Edit Product';

  @override
  String get price_1_value => 'Price 1 : ';

  @override
  String price_2_value(Object price) {
    return 'Price 2 : $price EGP';
  }

  @override
  String get action_addBrand => 'Create Brand';

  @override
  String get label_productCode => 'Product Code';

  @override
  String get label_productCodeHint => 'Enter product code';

  @override
  String get action_shopping => 'Shopping';

  @override
  String get title_shopping_screen => 'Product Booking';

  @override
  String get currency => 'EGP';

  @override
  String get label_totalPrice => 'Total Price';

  @override
  String get action_addToCart => 'Add to Cart';

  @override
  String get label_quantity => 'Quantity';

  @override
  String get message_orderSuccess => 'Order placed successfully';

  @override
  String get message_orderFailed => 'Order placement failed';

  @override
  String get message_quantityZero => 'Quantity must be greater than zero';

  @override
  String get message_reportGenerated => 'Report generated successfully';

  @override
  String get message_reportFailed => 'Report generation failed';

  @override
  String get message_noOrders => 'No orders available yet';

  @override
  String get tab_name_existingCustomer => 'Existing Customer';

  @override
  String get tab_name_newCustomer => 'New Customer';

  @override
  String get label_companyName => 'Company Name';

  @override
  String get label_selectCustomer => 'Select Customer';

  @override
  String get label_enterCustomerName => 'Enter Customer Name';

  @override
  String get action_createOrder => 'Create New Order';

  @override
  String get action_generateCustomerOrdersReport => 'Generate Customer Orders Report';

  @override
  String get action_viewAllOrders => 'View All Orders';

  @override
  String get error_selectCustomer => 'Please select a customer';

  @override
  String get error_enterCustomerName => 'Please enter customer name';

  @override
  String get label_orderValue => 'Order Value';

  @override
  String get label_addCustomer => 'Add Customer';

  @override
  String get label_companyLogo => 'Company Logo';

  @override
  String get action_addCustomer => 'Create Customer';

  @override
  String get action_save => 'Save';

  @override
  String get title_edit_company_screen => 'Edit Company';

  @override
  String get hint_companyName => 'Enter company name';

  @override
  String get hint_representativeName => 'Enter representative name';

  @override
  String get label_representativeName => 'Representative Name';

  @override
  String get label_customerName => 'Customer Name';

  @override
  String get hint_customerName => 'Enter customer name';

  @override
  String get title_add_customer_screen => 'Add Customer';

  @override
  String get message_companyInfoSaved => 'Company information saved successfully';

  @override
  String get message_companyInfoNotSaved => 'Failed to save company information';

  @override
  String get message_itemAddedToCart => 'Item added to cart successfully';

  @override
  String get message_selectCustomer => 'Please select a customer';

  @override
  String get message_invalidCompanyData => 'Please set company name and representative name';

  @override
  String get message_customerAddedSuccessfully => 'Customer added successfully';

  @override
  String get message_customerAddedFailed => 'Failed to add customer';

  @override
  String get action_view_pdf => 'View';

  @override
  String created_at_value(Object date) {
    return 'Created at : $date ';
  }

  @override
  String customer_name_value(Object name) {
    return 'Customer Name : $name ';
  }

  @override
  String total_price_value(Object total) {
    return 'Total Price : $total EGP';
  }

  @override
  String get title_orders_screen => 'Orders';

  @override
  String get empty_orders_list => 'No orders available';

  @override
  String get message_companyLogoRequired => 'Company logo is required';

  @override
  String get error_invalidPrice => 'Price must be a number';

  @override
  String get error_customerNameAlreadyExists => 'Customer name already exists';

  @override
  String get error_brandNameAlreadyExists => 'Brand name already exists';

  @override
  String get action_cancel => 'Cancel';

  @override
  String get title_customers_screen => 'Customers';

  @override
  String get empty_customers_list => 'No customers available';

  @override
  String get message_customers_deleted_successfully => 'Selected Customers deleted successfully';

  @override
  String get message_customers_deleted_failed => 'Failed to delete selected customers';

  @override
  String get message_orders_deleted_successfully => 'Selected Orders deleted successfully';

  @override
  String get message_orders_deleted_failed => 'Failed to delete selected orders';

  @override
  String get popUp_title_applyChanges => 'Apply Changes ?';

  @override
  String get action_yes => 'Yes';

  @override
  String get action_ignore => 'No';

  @override
  String get popUp_confirmation => 'Are you sure you want to apply these changes?';

  @override
  String get error_invalidDiscountPercentage => 'Invalid discount percentage';

  @override
  String get error_invalidDiscountPercentageRange => 'Discount percentage must be a number between 0 and 100';
}
