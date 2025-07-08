import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en')
  ];

  /// No description provided for @title_brandsAndProducts.
  ///
  /// In en, this message translates to:
  /// **'Brands & Products'**
  String get title_brandsAndProducts;

  /// No description provided for @title_add_brand_screen.
  ///
  /// In en, this message translates to:
  /// **'Add Brand'**
  String get title_add_brand_screen;

  /// No description provided for @add_brand.
  ///
  /// In en, this message translates to:
  /// **'Add Brand'**
  String get add_brand;

  /// No description provided for @action_viewAll.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get action_viewAll;

  /// No description provided for @action_edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get action_edit;

  /// No description provided for @action_delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get action_delete;

  /// No description provided for @label_addBrandImage.
  ///
  /// In en, this message translates to:
  /// **'Add brand image'**
  String get label_addBrandImage;

  /// No description provided for @label_brandName.
  ///
  /// In en, this message translates to:
  /// **'Brand Name'**
  String get label_brandName;

  /// No description provided for @label_brandNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter brand name'**
  String get label_brandNameHint;

  /// No description provided for @error_requiredField.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get error_requiredField;

  /// No description provided for @empty_brand_list.
  ///
  /// In en, this message translates to:
  /// **'No brands available'**
  String get empty_brand_list;

  /// No description provided for @label_addFirstBrand.
  ///
  /// In en, this message translates to:
  /// **'Start to add your first brand'**
  String get label_addFirstBrand;

  /// No description provided for @action_editBrand.
  ///
  /// In en, this message translates to:
  /// **'Edit Brand'**
  String get action_editBrand;

  /// No description provided for @title_edit_brand_screen.
  ///
  /// In en, this message translates to:
  /// **'Edit Brand'**
  String get title_edit_brand_screen;

  /// No description provided for @action_deleteBrand.
  ///
  /// In en, this message translates to:
  /// **'Delete Brand'**
  String get action_deleteBrand;

  /// No description provided for @empty_product_list.
  ///
  /// In en, this message translates to:
  /// **'No products available'**
  String get empty_product_list;

  /// No description provided for @label_addProductImage.
  ///
  /// In en, this message translates to:
  /// **'Add product image'**
  String get label_addProductImage;

  /// No description provided for @label_addExcelFile.
  ///
  /// In en, this message translates to:
  /// **'Add Excel File'**
  String get label_addExcelFile;

  /// No description provided for @label_productName.
  ///
  /// In en, this message translates to:
  /// **'Product Name'**
  String get label_productName;

  /// No description provided for @label_productNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter product name'**
  String get label_productNameHint;

  /// No description provided for @label_price1.
  ///
  /// In en, this message translates to:
  /// **'Price 1'**
  String get label_price1;

  /// No description provided for @label_price1Hint.
  ///
  /// In en, this message translates to:
  /// **'Enter price 1'**
  String get label_price1Hint;

  /// No description provided for @label_price2.
  ///
  /// In en, this message translates to:
  /// **'Price 2'**
  String get label_price2;

  /// No description provided for @label_price2Hint.
  ///
  /// In en, this message translates to:
  /// **'Enter price 2'**
  String get label_price2Hint;

  /// No description provided for @label_discountPercentage.
  ///
  /// In en, this message translates to:
  /// **'Discount Percentage'**
  String get label_discountPercentage;

  /// No description provided for @label_discountPercentageHint.
  ///
  /// In en, this message translates to:
  /// **'Enter discount percentage'**
  String get label_discountPercentageHint;

  /// No description provided for @label_selectBrand.
  ///
  /// In en, this message translates to:
  /// **'Select Brand'**
  String get label_selectBrand;

  /// No description provided for @label_selectBrandHint.
  ///
  /// In en, this message translates to:
  /// **'Select brand'**
  String get label_selectBrandHint;

  /// No description provided for @action_createProduct.
  ///
  /// In en, this message translates to:
  /// **'Add Products'**
  String get action_createProduct;

  /// No description provided for @title_add_product_screen.
  ///
  /// In en, this message translates to:
  /// **'Add Products'**
  String get title_add_product_screen;

  /// No description provided for @action_editProduct.
  ///
  /// In en, this message translates to:
  /// **'Edit Product'**
  String get action_editProduct;

  /// No description provided for @title_edit_product_screen.
  ///
  /// In en, this message translates to:
  /// **'Edit Product'**
  String get title_edit_product_screen;

  /// No description provided for @price_1_value.
  ///
  /// In en, this message translates to:
  /// **'Price 1 : '**
  String get price_1_value;

  /// No description provided for @price_2_value.
  ///
  /// In en, this message translates to:
  /// **'Price 2 : {price} EGP'**
  String price_2_value(Object price);

  /// No description provided for @action_addBrand.
  ///
  /// In en, this message translates to:
  /// **'Create Brand'**
  String get action_addBrand;

  /// No description provided for @label_productCode.
  ///
  /// In en, this message translates to:
  /// **'Product Code'**
  String get label_productCode;

  /// No description provided for @label_productCodeHint.
  ///
  /// In en, this message translates to:
  /// **'Enter product code'**
  String get label_productCodeHint;

  /// No description provided for @action_shopping.
  ///
  /// In en, this message translates to:
  /// **'Shopping'**
  String get action_shopping;

  /// No description provided for @title_shopping_screen.
  ///
  /// In en, this message translates to:
  /// **'Product Booking'**
  String get title_shopping_screen;

  /// No description provided for @currency.
  ///
  /// In en, this message translates to:
  /// **'EGP'**
  String get currency;

  /// No description provided for @label_totalPrice.
  ///
  /// In en, this message translates to:
  /// **'Total Price'**
  String get label_totalPrice;

  /// No description provided for @action_addToCart.
  ///
  /// In en, this message translates to:
  /// **'Add to Cart'**
  String get action_addToCart;

  /// No description provided for @label_quantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get label_quantity;

  /// No description provided for @message_orderSuccess.
  ///
  /// In en, this message translates to:
  /// **'Order placed successfully'**
  String get message_orderSuccess;

  /// No description provided for @message_orderFailed.
  ///
  /// In en, this message translates to:
  /// **'Order placement failed'**
  String get message_orderFailed;

  /// No description provided for @message_quantityZero.
  ///
  /// In en, this message translates to:
  /// **'Quantity must be greater than zero'**
  String get message_quantityZero;

  /// No description provided for @message_reportGenerated.
  ///
  /// In en, this message translates to:
  /// **'Report generated successfully'**
  String get message_reportGenerated;

  /// No description provided for @message_reportFailed.
  ///
  /// In en, this message translates to:
  /// **'Report generation failed'**
  String get message_reportFailed;

  /// No description provided for @message_noOrders.
  ///
  /// In en, this message translates to:
  /// **'No orders available yet'**
  String get message_noOrders;

  /// No description provided for @tab_name_existingCustomer.
  ///
  /// In en, this message translates to:
  /// **'Existing Customer'**
  String get tab_name_existingCustomer;

  /// No description provided for @tab_name_newCustomer.
  ///
  /// In en, this message translates to:
  /// **'New Customer'**
  String get tab_name_newCustomer;

  /// No description provided for @label_companyName.
  ///
  /// In en, this message translates to:
  /// **'Company Name'**
  String get label_companyName;

  /// No description provided for @label_selectCustomer.
  ///
  /// In en, this message translates to:
  /// **'Select Customer'**
  String get label_selectCustomer;

  /// No description provided for @label_enterCustomerName.
  ///
  /// In en, this message translates to:
  /// **'Enter Customer Name'**
  String get label_enterCustomerName;

  /// No description provided for @action_createOrder.
  ///
  /// In en, this message translates to:
  /// **'Create New Order'**
  String get action_createOrder;

  /// No description provided for @action_generateCustomerOrdersReport.
  ///
  /// In en, this message translates to:
  /// **'Generate Customer Orders Report'**
  String get action_generateCustomerOrdersReport;

  /// No description provided for @action_viewAllOrders.
  ///
  /// In en, this message translates to:
  /// **'View All Orders'**
  String get action_viewAllOrders;

  /// No description provided for @error_selectCustomer.
  ///
  /// In en, this message translates to:
  /// **'Please select a customer'**
  String get error_selectCustomer;

  /// No description provided for @error_enterCustomerName.
  ///
  /// In en, this message translates to:
  /// **'Please enter customer name'**
  String get error_enterCustomerName;

  /// No description provided for @label_orderValue.
  ///
  /// In en, this message translates to:
  /// **'Order Value'**
  String get label_orderValue;

  /// No description provided for @label_addCustomer.
  ///
  /// In en, this message translates to:
  /// **'Add Customer'**
  String get label_addCustomer;

  /// No description provided for @label_companyLogo.
  ///
  /// In en, this message translates to:
  /// **'Company Logo'**
  String get label_companyLogo;

  /// No description provided for @action_addCustomer.
  ///
  /// In en, this message translates to:
  /// **'Create Customer'**
  String get action_addCustomer;

  /// No description provided for @action_save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get action_save;

  /// No description provided for @title_edit_company_screen.
  ///
  /// In en, this message translates to:
  /// **'Edit Company'**
  String get title_edit_company_screen;

  /// No description provided for @hint_companyName.
  ///
  /// In en, this message translates to:
  /// **'Enter company name'**
  String get hint_companyName;

  /// No description provided for @hint_representativeName.
  ///
  /// In en, this message translates to:
  /// **'Enter representative name'**
  String get hint_representativeName;

  /// No description provided for @label_representativeName.
  ///
  /// In en, this message translates to:
  /// **'Representative Name'**
  String get label_representativeName;

  /// No description provided for @label_customerName.
  ///
  /// In en, this message translates to:
  /// **'Customer Name'**
  String get label_customerName;

  /// No description provided for @hint_customerName.
  ///
  /// In en, this message translates to:
  /// **'Enter customer name'**
  String get hint_customerName;

  /// No description provided for @title_add_customer_screen.
  ///
  /// In en, this message translates to:
  /// **'Add Customer'**
  String get title_add_customer_screen;

  /// No description provided for @message_companyInfoSaved.
  ///
  /// In en, this message translates to:
  /// **'Company information saved successfully'**
  String get message_companyInfoSaved;

  /// No description provided for @message_companyInfoNotSaved.
  ///
  /// In en, this message translates to:
  /// **'Failed to save company information'**
  String get message_companyInfoNotSaved;

  /// No description provided for @message_itemAddedToCart.
  ///
  /// In en, this message translates to:
  /// **'Item added to cart successfully'**
  String get message_itemAddedToCart;

  /// No description provided for @message_selectCustomer.
  ///
  /// In en, this message translates to:
  /// **'Please select a customer'**
  String get message_selectCustomer;

  /// No description provided for @message_invalidCompanyData.
  ///
  /// In en, this message translates to:
  /// **'Please set company name and representative name'**
  String get message_invalidCompanyData;

  /// No description provided for @message_customerAddedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Customer added successfully'**
  String get message_customerAddedSuccessfully;

  /// No description provided for @message_customerAddedFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to add customer'**
  String get message_customerAddedFailed;

  /// No description provided for @action_view_pdf.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get action_view_pdf;

  /// No description provided for @created_at_value.
  ///
  /// In en, this message translates to:
  /// **'Created at : {date} '**
  String created_at_value(Object date);

  /// No description provided for @customer_name_value.
  ///
  /// In en, this message translates to:
  /// **'Customer Name : {name} '**
  String customer_name_value(Object name);

  /// No description provided for @total_price_value.
  ///
  /// In en, this message translates to:
  /// **'Total Price : {total} EGP'**
  String total_price_value(Object total);

  /// No description provided for @title_orders_screen.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get title_orders_screen;

  /// No description provided for @empty_orders_list.
  ///
  /// In en, this message translates to:
  /// **'No orders available'**
  String get empty_orders_list;

  /// No description provided for @message_companyLogoRequired.
  ///
  /// In en, this message translates to:
  /// **'Company logo is required'**
  String get message_companyLogoRequired;

  /// No description provided for @error_invalidPrice.
  ///
  /// In en, this message translates to:
  /// **'Price must be a number'**
  String get error_invalidPrice;

  /// No description provided for @error_customerNameAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'Customer name already exists'**
  String get error_customerNameAlreadyExists;

  /// No description provided for @error_brandNameAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'Brand name already exists'**
  String get error_brandNameAlreadyExists;

  /// No description provided for @action_cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get action_cancel;

  /// No description provided for @title_customers_screen.
  ///
  /// In en, this message translates to:
  /// **'Customers'**
  String get title_customers_screen;

  /// No description provided for @empty_customers_list.
  ///
  /// In en, this message translates to:
  /// **'No customers available'**
  String get empty_customers_list;

  /// No description provided for @message_customers_deleted_successfully.
  ///
  /// In en, this message translates to:
  /// **'Selected Customers deleted successfully'**
  String get message_customers_deleted_successfully;

  /// No description provided for @message_customers_deleted_failed.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete selected customers'**
  String get message_customers_deleted_failed;

  /// No description provided for @message_orders_deleted_successfully.
  ///
  /// In en, this message translates to:
  /// **'Selected Orders deleted successfully'**
  String get message_orders_deleted_successfully;

  /// No description provided for @message_orders_deleted_failed.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete selected orders'**
  String get message_orders_deleted_failed;

  /// No description provided for @popUp_title_applyChanges.
  ///
  /// In en, this message translates to:
  /// **'Apply Changes ?'**
  String get popUp_title_applyChanges;

  /// No description provided for @action_yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get action_yes;

  /// No description provided for @action_ignore.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get action_ignore;

  /// No description provided for @popUp_confirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to apply these changes?'**
  String get popUp_confirmation;

  /// No description provided for @error_invalidDiscountPercentage.
  ///
  /// In en, this message translates to:
  /// **'Invalid discount percentage'**
  String get error_invalidDiscountPercentage;

  /// No description provided for @error_invalidDiscountPercentageRange.
  ///
  /// In en, this message translates to:
  /// **'Discount percentage must be a number between 0 and 100'**
  String get error_invalidDiscountPercentageRange;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar': return AppLocalizationsAr();
    case 'en': return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
