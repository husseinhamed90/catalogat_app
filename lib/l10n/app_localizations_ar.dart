// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get title_brandsAndProducts => 'البراندات والمنتجات';

  @override
  String get title_add_brand_screen => 'إضافة براند';

  @override
  String get add_brand => 'إضافة براند';

  @override
  String get action_viewAll => 'عرض الكل';

  @override
  String get action_edit => 'تعديل';

  @override
  String get action_delete => 'حذف';

  @override
  String get label_addBrandImage => 'إضافة صورة للبراند';

  @override
  String get label_brandName => 'اسم البراند';

  @override
  String get label_brandNameHint => 'أدخل اسم البراند';

  @override
  String get error_requiredField => 'هذا الحقل مطلوب';

  @override
  String get empty_brand_list => 'لا توجد براندات متاحة';

  @override
  String get label_addFirstBrand => 'أضف أول براند لك';

  @override
  String get action_editBrand => 'تحديث البراند';

  @override
  String get title_edit_brand_screen => 'تحديث البراند';

  @override
  String get action_deleteBrand => 'حذف البراند';

  @override
  String get empty_product_list => 'لا توجد منتجات متاحة';

  @override
  String get label_addProductImage => 'إضافة صورة للمنتج';

  @override
  String get label_addExcelFile => 'إضافة ملف إكسل';

  @override
  String get label_productName => 'اسم المنتج';

  @override
  String get label_productNameHint => 'أدخل اسم المنتج';

  @override
  String get label_price1 => 'السعر';

  @override
  String get label_price1Hint => 'أدخل السعر';

  @override
  String get label_price2 => 'سعر الجملة';

  @override
  String get label_price2Hint => 'أدخل سعر الجملة';

  @override
  String get label_discountPercentage => 'نسبة الخصم';

  @override
  String get label_discountPercentageHint => 'أدخل نسبة الخصم';

  @override
  String get label_selectBrand => 'اختر البراند';

  @override
  String get label_selectBrandHint => 'اختر البراند';

  @override
  String get action_createProduct => 'إضافة المنتجات';

  @override
  String get title_add_product_screen => 'إضافة منتجات';

  @override
  String get action_editProduct => 'تحديث المنتج';

  @override
  String get title_edit_product_screen => 'تحديث المنتج';

  @override
  String get price_1_value => 'السعر : ';

  @override
  String price_2_value(Object price) {
    return 'الجملة : $price ج.م';
  }

  @override
  String get action_addBrand => 'إضافة براند';

  @override
  String get label_productCode => 'كود المنتج';

  @override
  String get label_productCodeHint => 'أدخل كود المنتج';

  @override
  String get action_shopping => 'تسوق';

  @override
  String get title_shopping_screen => 'حجز المنتج';

  @override
  String get currency => 'ج.م';

  @override
  String get label_totalPrice => 'السعر الكلي';

  @override
  String get action_addToCart => 'إضافة إلى السلة';

  @override
  String get label_quantity => 'الكمية';

  @override
  String get message_orderSuccess => 'تم حجز المنتج بنجاح';

  @override
  String get message_orderFailed => 'فشل حجز المنتج';

  @override
  String get message_quantityZero => 'الكمية يجب أن تكون أكبر من 0';

  @override
  String get message_reportGenerated => 'تم إنشاء التقرير بنجاح';

  @override
  String get message_reportFailed => 'فشل إنشاء التقرير';

  @override
  String get message_noOrders => 'لا توجد طلبات حتي الآن';

  @override
  String get tab_name_existingCustomer => 'عميل موجود';

  @override
  String get tab_name_newCustomer => 'عميل جديد';

  @override
  String get label_companyName => 'اسم الشركة';

  @override
  String get label_selectCustomer => 'اختر عميل';

  @override
  String get label_enterCustomerName => 'أدخل اسم العميل';

  @override
  String get action_createOrder => 'إنشاء طلب جديد';

  @override
  String get action_generateCustomerOrdersReport => 'إنشاء تقرير طلبات للعميل';

  @override
  String get action_viewAllOrders => 'عرض جميع الطلبات';

  @override
  String get error_selectCustomer => 'الرجاء اختيار عميل';

  @override
  String get error_enterCustomerName => 'الرجاء إدخال اسم العميل الجديد';

  @override
  String get label_orderValue => 'قيمة الاوردر';

  @override
  String get label_addCustomer => 'إضافة عميل';

  @override
  String get label_companyLogo => 'شعار الشركة';

  @override
  String get action_addCustomer => 'إضافة عميل';

  @override
  String get action_save => 'حفظ';

  @override
  String get title_edit_company_screen => 'تحديث الشركة';

  @override
  String get hint_companyName => 'أدخل اسم الشركة';

  @override
  String get hint_representativeName => 'أدخل اسم المندوب';

  @override
  String get label_representativeName => 'اسم المندوب';

  @override
  String get label_customerName => 'اسم العميل';

  @override
  String get hint_customerName => 'أدخل اسم العميل';

  @override
  String get title_add_customer_screen => 'إضافة عميل';

  @override
  String get message_companyInfoSaved => 'تم حفظ معلومات الشركة بنجاح';

  @override
  String get message_companyInfoNotSaved => 'فشل حفظ معلومات الشركة';

  @override
  String get message_itemAddedToCart => 'تمت إضافة المنتج إلى السلة';

  @override
  String get message_selectCustomer => 'الرجاء اختيار عميل';

  @override
  String get message_invalidCompanyData => 'برجاء تحديد اسم المندوب و اسم الشركة';

  @override
  String get message_customerAddedSuccessfully => 'تم إضافة العميل بنجاح';

  @override
  String get message_customerAddedFailed => 'فشل إضافة العميل';

  @override
  String get action_view_pdf => 'عرض';

  @override
  String created_at_value(Object date) {
    return 'بتاريخ : $date';
  }

  @override
  String customer_name_value(Object name) {
    return 'اسم العميل : $name';
  }

  @override
  String total_price_value(Object total) {
    return 'قيمة الطلب : $total ج.م';
  }

  @override
  String get title_orders_screen => 'الأوردرات';

  @override
  String get empty_orders_list => 'لا توجد أوردرات حتي الآن';

  @override
  String get message_companyLogoRequired => 'شعار الشركة مطلوب';

  @override
  String get error_invalidPrice => 'الرجاء إدخال سعر صالح';

  @override
  String get error_customerNameAlreadyExists => 'اسم العميل موجود بالفعل';

  @override
  String get error_brandNameAlreadyExists => 'اسم البراند موجود بالفعل';

  @override
  String get action_cancel => 'إلغاء';

  @override
  String get title_customers_screen => 'العملاء';

  @override
  String get empty_customers_list => 'لا توجد عملاء متاحة';

  @override
  String get message_customers_deleted_successfully => 'تم الحذف بنجاح';

  @override
  String get message_customers_deleted_failed => 'فشل الحذف';

  @override
  String get message_orders_deleted_successfully => 'تم الحذف بنجاح';

  @override
  String get message_orders_deleted_failed => 'فشل الحذف';

  @override
  String get popUp_title_applyChanges => 'حفظ التغييرات';

  @override
  String get action_yes => 'نعم';

  @override
  String get action_ignore => 'تجاهل';

  @override
  String get popUp_confirmation => 'هل تريد حفظ التغيرات  ؟';

  @override
  String get error_invalidDiscountPercentage => 'الرجاء إدخال نسبة خصم صالحة';

  @override
  String get error_invalidDiscountPercentageRange => 'الرجاء إدخال نسبة خصم صالحة بين 0 و 100';
}
