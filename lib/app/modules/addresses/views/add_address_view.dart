import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../core/utils/app_validators.dart';
import '../../../data/models/address_model.dart';
import '../../../data/repositories/user_repository.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../cart/controllers/cart_controller.dart';
import '../controllers/addresses_controller.dart';

/// Add / Edit Shipping Address screen matching Figma `4207:104062` (`steps/108/media_0.png`) pixel-for-pixel.
class AddAddressView extends StatefulWidget {
  const AddAddressView({super.key});

  @override
  State<AddAddressView> createState() => _AddAddressViewState();
}

class _AddAddressViewState extends State<AddAddressView> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _firstNameCtrl;
  late final TextEditingController _lastNameCtrl;
  late final TextEditingController _streetCtrl;
  late final TextEditingController _apartmentCtrl;
  late final TextEditingController _postalCtrl;
  late final TextEditingController _cityCtrl;
  late final TextEditingController _countryCtrl;

  AddressModel? _editing;
  bool _fromCheckout = false;

  @override
  void initState() {
    super.initState();
    final args = (Get.arguments as Map<String, dynamic>?) ?? {};
    _editing = args['address'] as AddressModel?;
    _fromCheckout = (args['fromCheckout'] as bool?) ?? false;

    final fullName = (_editing?.recipientName ?? '').trim();
    final parts = fullName.isEmpty
        ? const <String>[]
        : fullName.split(RegExp(r'\s+'));
    final first = parts.isNotEmpty ? parts.first : '';
    final last = parts.length > 1 ? parts.sublist(1).join(' ') : '';

    _firstNameCtrl = TextEditingController(text: first);
    _lastNameCtrl = TextEditingController(text: last);
    _streetCtrl = TextEditingController(text: _editing?.streetLine1 ?? '');
    _apartmentCtrl = TextEditingController(text: _editing?.streetLine2 ?? '');
    _postalCtrl = TextEditingController(text: _editing?.postalCode ?? '');
    _cityCtrl = TextEditingController(text: _editing?.city ?? '');
    _countryCtrl = TextEditingController(text: _editing?.country ?? 'Canada');
  }

  @override
  void dispose() {
    _firstNameCtrl.dispose();
    _lastNameCtrl.dispose();
    _streetCtrl.dispose();
    _apartmentCtrl.dispose();
    _postalCtrl.dispose();
    _cityCtrl.dispose();
    _countryCtrl.dispose();
    super.dispose();
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final fullName =
        '${_firstNameCtrl.text.trim()} ${_lastNameCtrl.text.trim()}'.trim();

    final model = AddressModel(
      id: _editing?.id ?? 'addr-${DateTime.now().millisecondsSinceEpoch}',
      recipientName: fullName,
      phoneNumber: _editing?.phoneNumber ?? '+1 (416) 555-0194',
      streetLine1: _streetCtrl.text.trim(),
      streetLine2: _apartmentCtrl.text.trim(),
      city: _cityCtrl.text.trim(),
      province: _editing?.province ?? 'ON',
      postalCode: _postalCtrl.text.trim().toUpperCase(),
      country: _countryCtrl.text.trim().isEmpty
          ? 'Canada'
          : _countryCtrl.text.trim(),
      label: _editing?.label ?? 'Home',
      isDefault: _editing?.isDefault ?? true,
    );

    if (_fromCheckout && Get.isRegistered<CartController>()) {
      Get.find<CartController>().addNewAddress(
        model,
        editingId: _editing?.id,
      );
    } else if (Get.isRegistered<AddressesController>()) {
      Get.find<AddressesController>().saveAddress(
        model,
        editingId: _editing?.id,
      );
    } else {
      final repo = Get.find<UserRepository>();
      final existing = List<AddressModel>.from(repo.fetchAddresses());
      if (_editing != null) {
        final idx = existing.indexWhere((a) => a.id == _editing!.id);
        if (idx != -1) {
          existing[idx] = model;
        } else {
          existing.insert(0, model);
        }
      } else {
        existing.insert(0, model);
      }
      repo.saveAddresses(existing);
    }
    Get.back<void>();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgSurface,
      appBar: CustomAppBar(
        title: _editing != null
            ? 'Edit shipping address'
            : 'Add new shipping address',
        backgroundColor: AppColors.bgCanvas,
      ),
      body: ResponsiveContainer(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: _AddressFormField(
                              label: 'First Name',
                              hintText: 'Enter first name',
                              controller: _firstNameCtrl,
                              validator: (v) => AppValidators.requiredField(
                                v,
                                label: 'First name',
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _AddressFormField(
                              label: 'Last Name',
                              hintText: 'Enter last name',
                              controller: _lastNameCtrl,
                              validator: (v) => AppValidators.requiredField(
                                v,
                                label: 'Last name',
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _AddressFormField(
                        label: 'Street address',
                        hintText: 'Enter street address',
                        controller: _streetCtrl,
                        validator: (v) => AppValidators.requiredField(
                          v,
                          label: 'Street address',
                        ),
                      ),
                      const SizedBox(height: 16),
                      _AddressFormField(
                        label: 'Apartment, suite, etc.',
                        hintText: 'Enter address',
                        controller: _apartmentCtrl,
                      ),
                      const SizedBox(height: 16),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: _AddressFormField(
                              label: 'Postal Code',
                              hintText: 'Enter postal code',
                              controller: _postalCtrl,
                              validator: AppValidators.postalCode,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _AddressFormField(
                              label: 'City',
                              hintText: 'Enter city',
                              controller: _cityCtrl,
                              validator: (v) => AppValidators.requiredField(
                                v,
                                label: 'City',
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _AddressFormField(
                        label: 'Country / region',
                        hintText: 'Canada',
                        controller: _countryCtrl,
                        validator: (v) => AppValidators.requiredField(
                          v,
                          label: 'Country / region',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                child: Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: AppDimensions.buttonHeightLg,
                        child: TextButton(
                          style: TextButton.styleFrom(
                            backgroundColor: AppColors.bgElevated,
                            foregroundColor: AppColors.textPrimary,
                            shape: const RoundedRectangleBorder(
                              borderRadius: AppRadius.button,
                            ),
                          ),
                          onPressed: () => Get.back<void>(),
                          child: Text(
                            'CANCEL',
                            style: AppTextStyles.uiButtonLg.copyWith(
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: CustomButton(
                        label: 'SAVE ADDRESS',
                        variant: CustomButtonVariant.primary,
                        onPressed: _save,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AddressFormField extends StatelessWidget {
  const _AddressFormField({
    required this.label,
    required this.hintText,
    required this.controller,
    this.validator,
  });

  final String label;
  final String hintText;
  final TextEditingController controller;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: AppTextStyles.paragraphDefault.copyWith(
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          validator: validator,
          style: AppTextStyles.paragraphDefault.copyWith(
            fontWeight: FontWeight.w500,
            color: AppColors.textPrimary,
          ),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: AppTextStyles.paragraphDefault.copyWith(
              fontWeight: FontWeight.w500,
              color: AppColors.textMuted,
            ),
            filled: true,
            fillColor: AppColors.bgSurface,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 15,
            ),
            border: const OutlineInputBorder(
              borderRadius: AppRadius.input,
              borderSide: BorderSide(color: AppColors.borderSubtle),
            ),
            enabledBorder: const OutlineInputBorder(
              borderRadius: AppRadius.input,
              borderSide: BorderSide(color: AppColors.borderSubtle),
            ),
            focusedBorder: const OutlineInputBorder(
              borderRadius: AppRadius.input,
              borderSide: BorderSide(color: AppColors.textPrimary, width: 1.2),
            ),
            errorBorder: const OutlineInputBorder(
              borderRadius: AppRadius.input,
              borderSide: BorderSide(color: AppColors.stateError),
            ),
            focusedErrorBorder: const OutlineInputBorder(
              borderRadius: AppRadius.input,
              borderSide: BorderSide(color: AppColors.stateError, width: 1.2),
            ),
          ),
        ),
      ],
    );
  }
}
