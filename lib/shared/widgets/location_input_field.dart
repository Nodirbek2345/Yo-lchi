import 'package:flutter/material.dart';
import '../../core/app_constants.dart';

/// Styled text field for location inputs
class LocationInputField extends StatelessWidget {
  final String hint;
  final IconData icon;
  final TextEditingController? controller;
  final Color? iconColor;

  const LocationInputField({
    super.key,
    required this.hint,
    required this.icon,
    this.controller,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppConstants.bgInput,
        borderRadius: BorderRadius.circular(AppConstants.radiusSm),
      ),
      child: TextField(
        controller: controller,
        style: const TextStyle(color: AppConstants.textWhite, fontSize: 15, fontWeight: FontWeight.w500),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: AppConstants.textMuted),
          prefixIcon: Padding(
            padding: const EdgeInsets.only(left: 14, right: 10),
            child: Icon(icon, color: iconColor ?? AppConstants.taxiYellow, size: 20),
          ),
          prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }
}
