import 'package:catalogat_app/core/constants/app_constants.dart';
import 'package:catalogat_app/core/services/file_picker_service.dart';
import 'package:catalogat_app/domain/entities/entities.dart';
import 'package:catalogat_app/presentation/blocs/blocs.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:catalogat_app/core/dependencies.dart';
import 'package:catalogat_app/presentation/widgets/widgets.dart';
import 'package:image_picker/image_picker.dart';

class AddNewProductScreen extends StatefulWidget {
  const AddNewProductScreen({super.key, required this.brandsCubit});

  final BrandsCubit brandsCubit;

  @override
  State<AddNewProductScreen> createState() => _AddNewProductScreenState();
}

class _AddNewProductScreenState extends State<AddNewProductScreen> {

  final _formKey = GlobalKey<FormState>();

  final FocusNode _discountPercentFocusNode = FocusNode();
  final TextEditingController _discountPercentController = TextEditingController();

  late BrandsCubit _brandsCubit;
  late List<BrandEntity> _brands;

  @override
  void initState() {
    super.initState();
    _brandsCubit = widget.brandsCubit;
    _brands = _brandsCubit.state.brandsResource.data ?? [];
    _brandsCubit.resetState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _brandsCubit,
      child: PrimaryScaffold(
        bottomNavigationBar: Padding(
          padding: EdgeInsets.all(Dimens.verticalLarge),
          child: SizedBox(
            width: double.infinity,
            child: BlocBuilder<BrandsCubit, BrandsState>(
              buildWhen: (previous, current) {
                if(previous.selectedBrand != current.selectedBrand) return true;
                if(previous.excelFile != current.excelFile) return true;
                if(previous.addBulkOfProductsResource != current.addBulkOfProductsResource) return true;
                return false;
              },
              builder: (context, state) {
                return ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    padding: EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () async{
                    if (_formKey.currentState!.validate() && state.excelFile != null) {
                      print("sdfdsfsdfdf");
                      double discountPercent = double.tryParse(_discountPercentController.text) ?? 0.0;
                      final addProductSuccess = await _brandsCubit.addBulkOfProducts(discountPercent);
                      if(addProductSuccess.$1) {
                        _brandsCubit.getBrands(false);
                        ScaffoldMessenger.of(globalKey.currentContext!).showSnackBar(
                          SnackBar(
                            content: Text(addProductSuccess.$2),
                            backgroundColor: Colors.green,
                          ),
                        );
                        if(context.mounted) Navigator.of(context).pop();
                      }
                      else{
                        ScaffoldMessenger.of(globalKey.currentContext!).showSnackBar(
                          SnackBar(
                            content: Text(addProductSuccess.$2),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    }
                  },
                  child: Builder(
                      builder: (context) {
                        if (state.addBulkOfProductsResource.isLoading) {
                          return CircularProgressIndicator(
                            color: Colors.white,
                          );
                        }
                        return Text(context.l10n.action_createProduct, style: TextStyle(fontSize: FontSize.medium, color: Colors.white));
                      }
                  ),
                );
              },
            ),
          ),
        ),
        backgroundColor: AppColors.background,
        appBar: PrimaryAppBar(title: context.l10n.title_add_product_screen, color: AppColors.background,),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          padding: EdgeInsets.all(Dimens.verticalLarge),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Gap(Dimens.verticalXXLarge),
                  InkWell(
                    borderRadius: BorderRadius.circular(90),
                    onTap: () async {
                      final pickedFile = await FilePickerService.pickFile();
                      if (pickedFile != null) {
                        _brandsCubit.setFileImage(XFile(pickedFile));
                      }
                    },
                    child: BlocBuilder<BrandsCubit,BrandsState>(
                        bloc: _brandsCubit,
                        buildWhen: (prevState, currentState) {
                          if (prevState.excelFile != currentState.excelFile) return true;
                          return false;
                        },
                        builder: (context,state) {
                          if (state.excelFile != null) {
                            return ClipRRect(
                              borderRadius: BorderRadius.circular(90),
                              child: SvgPicture.asset(
                                Assets.icons.icExcel,
                                fit: BoxFit.cover,
                                width: 100,
                                height: 100,
                              ),
                            );
                          }
                          return DottedBorder(
                            padding: EdgeInsets.zero,
                            borderType: BorderType.Circle,
                            dashPattern: [6, 3],
                            child: CircleAvatar(
                              radius: 90,
                              backgroundColor: Colors.transparent,
                              child: Center(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    SvgPicture.asset(
                                      Assets.icons.icExcel,
                                      width: 40,
                                      height: 40,
                                    ),
                                    Gap(Dimens.verticalSemiSmall),
                                    Text(
                                      context.l10n.label_addExcelFile,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: FontSize.xSmall,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }
                    ),
                  ),
                  Gap(Dimens.verticalLarge),
                  BlocBuilder<BrandsCubit, BrandsState>(
                    buildWhen: (previous, current) {
                      if(previous.productPrice2 != current.productPrice2) return true;
                      return false;
                    },
                    builder: (context, state) {
                      return TextInputField(
                        keyboardType: TextInputType.number,
                        focusNode: _discountPercentFocusNode,
                        validator: (value) {
                          if (value == null || value.isEmpty) return context.l10n.error_requiredField;
                          if (double.tryParse(value) == null) return context.l10n.error_invalidDiscountPercentage;
                          if (double.tryParse(value)! < 0 || double.tryParse(value)! > 100) {
                            return context.l10n.error_invalidDiscountPercentageRange;
                          }
                          return null;
                        },
                        controller: _discountPercentController,
                        label: context.l10n.label_discountPercentage,
                        hint: context.l10n.label_discountPercentageHint,
                      );
                    },
                  ),
                  Gap(Dimens.verticalLarge),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.l10n.label_selectBrand,
                        style: TextStyle(
                          fontSize: FontSize.medium,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      Gap(Dimens.verticalSemiSmall),
                      BlocBuilder<BrandsCubit, BrandsState>(
                        buildWhen: (previous, current) {
                          if(previous.selectedBrand != current.selectedBrand) return true;
                          return false;
                        },
                        builder: (context, state) {
                          return PrimaryDropDown(
                            selectedItem: state.selectedBrand,
                            items: _brands,
                            hintText: context.l10n.label_selectBrandHint,
                            onChanged: (value) {
                              _brandsCubit.selectedBrand(value);
                            },
                            validator: (value) {
                              if (value == null || value.name == null || value.name!.isEmpty) {
                                return context.l10n.error_requiredField;
                              }
                              return null;
                            },
                            displayValue: (BrandEntity item) => item.name ?? "",
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
