import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_responsive.dart';
import '../../../core/utils/app_validators.dart';
import '../../../data/models/address_model.dart';
import '../../../data/repositories/user_repository.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_controls.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../../cart/controllers/cart_controller.dart';
import '../controllers/addresses_controller.dart';

/// Add / Edit Shipping Address screen matching Figma `3956:50690` & `4207:104062`.
class AddAddressView extends StatefulWidget {
  const AddAddressView({super.key});

  @override
  State<AddAddressView> createState() => _AddAddressViewState();
}

class _AddAddressViewState extends State<AddAddressView> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _phoneCtrl;
  late final TextEditingController _line1Ctrl;
  late final TextEditingController _line2Ctrl;
  late final TextEditingController _cityCtrl;
  late final TextEditingController _provinceCtrl;
  late final TextEditingController _postalCtrl;
  late final TextEditingController _countryCtrl;
  late final TextEditingController _labelCtrl;

  AddressModel? _editing;
  bool _fromCheckout = false;
  bool _isDefault = true;

  @override
  void initState() {
    super.initState();
    final args = (Get.arguments as Map<String, dynamic>?) ?? {};
    _editing = args['address'] as AddressModel?;
    _fromCheckout = (args['fromCheckout'] as bool?) ?? false;

    _nameCtrl = TextEditingController(text: _editing?.recipientName ?? '');
    _phoneCtrl = TextEditingController(text: _editing?.phoneNumber ?? '');
    _line1Ctrl = TextEditingController(text: _editing?.streetLine1 ?? '');
    _line2Ctrl = TextEditingController(text: _editing?.streetLine2 ?? '');
    _cityCtrl = TextEditingController(text: _editing?.city ?? '');
    _provinceCtrl = TextEditingController(text: _editing?.province ?? '');
    _postalCtrl = TextEditingController(text: _editing?.postalCode ?? '');
    _countryCtrl = TextEditingController(text: _editing?.country ?? 'Canada');
    _labelCtrl = TextEditingController(text: _editing?.label ?? 'Home');
    _isDefault = _editing?.isDefault ?? true;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _line1Ctrl.dispose();
    _line2Ctrl.dispose();
    _cityCtrl.dispose();
    _provinceCtrl.dispose();
    _postalCtrl.dispose();
    _countryCtrl.dispose();
    _labelCtrl.dispose();
    super.dispose();
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final model = AddressModel(
      id: _editing?.id ?? 'addr-${DateTime.now().millisecondsSinceEpoch}',
      recipientName: _nameCtrl.text.trim(),
      phoneNumber: _phoneCtrl.text.trim(),
      streetLine1: _line1Ctrl.text.trim(),
      streetLine2: _line2Ctrl.text.trim(),
      city: _cityCtrl.text.trim(),
      province: _provinceCtrl.text.trim(),
      postalCode: _postalCtrl.text.trim().toUpperCase(),
      country: _countryCtrl.text.trim(),
      label: _labelCtrl.text.trim().isEmpty ? 'Home' : _labelCtrl.text.trim(),
      isDefault: _isDefault,
    );

    if (_fromCheckout && Get.isRegistered<CartController>()) {
      Get.find<CartController>().addNewAddress(model);
    } else if (Get.isRegistered<AddressesController>()) {
      Get.find<AddressesController>()
          .saveAddress(model, editingId: _editing?.id);
    } else {
      final repo = Get.find<UserRepository>();
      final existing = List<AddressModel>.from(repo.fetchAddresses());
      existing.insert(0, model);
      repo.saveAddresses(existing);
    }
    Get.back<void>();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: _editing != null ? 'Edit Address' : 'Add Shipping Address',
      ),
      body: ResponsiveContainer(
        maxWidth: 540,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                CustomTextField(
                  label: 'FULL NAME',
                  hintText: 'Alexandra Morgan',
                  controller: _nameCtrl,
                  validator: (v) =>
                      AppValidators.requiredField(v, label: 'Full name'),
                ),
                const SizedBox(height: 14),
                CustomTextField(
                  label: 'PHONE NUMBER',
                  hintText: '+1 (416) 555-0194',
                  controller: _phoneCtrl,
                  keyboardType: TextInputType.phone,
                  validator: AppValidators.phone,
                ),
                const SizedBox(height: 14),
                CustomTextField(
                  label: 'STREET ADDRESS',
                  hintText: '188 Yorkville Avenue',
                  controller: _line1Ctrl,
                  validator: (v) =>
                      AppValidators.requiredField(v, label: 'Street address'),
                ),
                const SizedBox(height: 14),
                CustomTextField(
                  label: 'SUITE / UNIT (OPTIONAL)',
                  hintText: 'Suite 1402',
                  controller: _line2Ctrl,
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: CustomTextField(
                        label: 'CITY',
                        hintText: 'Toronto',
                        controller: _cityCtrl,
                        validator: (v) =>
                            AppValidators.requiredField(v, label: 'City'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: CustomTextField(
                        label: 'PROVINCE',
                        hintText: 'ON',
                        controller: _provinceCtrl,
                        validator: (v) =>
                            AppValidators.requiredField(v, label: 'Province'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: CustomTextField(
                        label: 'POSTAL CODE',
                        hintText: 'M5R 1C4',
                        controller: _postalCtrl,
                        validator: AppValidators.postalCode,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: CustomTextField(
                        label: 'COUNTRY',
                        controller: _countryCtrl,
                        validator: (v) =>
                            AppValidators.requiredField(v, label: 'Country'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                CustomTextField(
                  label: 'ADDRESS LABEL',
                  hintText: 'Primary Residence / Studio',
                  controller: _labelCtrl,
                ),
                const SizedBox(height: 10),
                CustomCheckbox(
                  value: _isDefault,
                  label: 'Save as default shipping address',
                  onChanged: (v) => setState(() => _isDefault = v),
                ),
                const SizedBox(height: 22),
                CustomButton(
                  label: 'Save Address',
                  onPressed: _save,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
