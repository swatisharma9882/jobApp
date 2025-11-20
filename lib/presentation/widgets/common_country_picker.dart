import 'package:flutter/material.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter_libphonenumber/flutter_libphonenumber.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/core/utils/validations_file.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_form_text_field.dart';
import 'package:flutter/services.dart';

class PhoneFieldWithCountryPicker extends StatefulWidget {
  final TextEditingController phoneController;
  final bool required;
  final String? hintText;
  final FocusNode? focusNode;

  const PhoneFieldWithCountryPicker({
    super.key,
    required this.phoneController,
    this.required = true,
    this.hintText,
    this.focusNode
  });

  @override
  State<PhoneFieldWithCountryPicker> createState() => PhoneFieldWithCountryPickerState();
}

class PhoneFieldWithCountryPickerState extends State<PhoneFieldWithCountryPicker> {
  Country _selectedCountry = Country(
    phoneCode: "91",
    countryCode: "IN",
    e164Sc: 0,
    geographic: true,
    level: 1,
    name: "India",
    example: "9123456789",
    displayName: "India",
    displayNameNoCountryCode: "India",
    e164Key: "",
  );

  int? _maxLength;

  @override
  void initState() {
    super.initState();
    _setMaxLength("IN");
  }

  Future<void> _setMaxLength(String isoCode) async {
    final metadata = await getAllSupportedRegions();
    final region = metadata[isoCode];

    if (region != null && mounted) {
      try {
        final parsed = await parse(region.exampleNumberMobileInternational, region: isoCode);

        final nationalNumber = parsed['national_number'] as String?;
        setState(() {
          _maxLength = nationalNumber?.length ?? region.exampleNumberMobileNational.length;
        });
      } catch (_) {
        setState(() {
          _maxLength = region.exampleNumberMobileNational.length;
        });
      }
    } else {
      setState(() {
        _maxLength = 15; // fallback
      });
    }
  }

  void _pickCountry() {
    showCountryPicker(
      context: context,
      showPhoneCode: true,
      searchAutofocus: true,
      moveAlongWithKeyboard: true,

      countryListTheme: CountryListThemeData(
        bottomSheetHeight: MediaQuery.of(context).size.height * 0.5,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      onSelect: (Country country) {
        setState(() {
          _selectedCountry = country;
          widget.phoneController.clear();
        });
        _setMaxLength(country.countryCode);
      },
    );
  }

  String get fullPhoneNumber => "+${_selectedCountry.phoneCode}${widget.phoneController.text}";

  Country get selectedCountry => _selectedCountry;

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      label: S.of(context).mobileNumber,
      controller: widget.phoneController,
      keyboardType: TextInputType.phone,
      focusNode: widget.focusNode,
      validator: (value) => AppValidator.validateMobile(value),
      inputFormatter: [
        LengthLimitingTextInputFormatterNoCounter(_maxLength ?? 15),
        FilteringTextInputFormatter.digitsOnly,
      ],

      prefix: FittedBox(
        child: InkWell(
          onTap: _pickCountry,
          child: Text(
            "${_selectedCountry.flagEmoji}+${_selectedCountry.phoneCode}",
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              letterSpacing: 1,
              overflow: TextOverflow.ellipsis,
              fontWeight: FontWeight.w500,
              fontSize: SizeConfig.responsiveTextSize(17),
            ),
          ),
        ),
      ),
    );
  }
}

class LengthLimitingTextInputFormatterNoCounter extends TextInputFormatter {
  final int maxLength;

  LengthLimitingTextInputFormatterNoCounter(this.maxLength);

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text.length > maxLength) {
      return oldValue;
    }
    return newValue;
  }
}
