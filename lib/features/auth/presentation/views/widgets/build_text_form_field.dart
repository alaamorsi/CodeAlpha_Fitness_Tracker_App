import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:flutter/material.dart';

/// A labelled field. Password fields get a button that shows the text.
class BuildTextFormField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final bool isPassword;
  final IconData prefixIcon;
  final String? Function(String?) onValidate;
  final IconData? suffixIcon;
  final void Function() suffixOnPressed;

  const BuildTextFormField({
    super.key,
    required this.label,
    required this.isPassword,
    required this.prefixIcon,
    required this.onValidate,
    required this.suffixOnPressed,
    required this.suffixIcon,
    required this.controller,
  });

  @override
  State<BuildTextFormField> createState() => _BuildTextFormFieldState();
}

class _BuildTextFormFieldState extends State<BuildTextFormField> {
  late bool isHidden = widget.isPassword;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ExcludeSemantics(
          child: Text(widget.label, style: appTextTheme.titleSmall),
        ),
        const SizedBox(height: 8),
        Semantics(
          label: widget.label,
          child: TextFormField(
            controller: widget.controller,
            style: appTextTheme.bodyLarge,
            validator: (String? value) {
              return;
            },
            obscureText: isHidden,
            decoration: InputDecoration(
              prefixIcon: Icon(widget.prefixIcon, size: 22),
              suffixIcon: widget.isPassword
                  ? IconButton(
                      tooltip: isHidden ? 'Show password' : 'Hide password',
                      onPressed: () {
                        setState(() {
                          isHidden = !isHidden;
                        });
                        widget.suffixOnPressed();
                      },
                      icon: Icon(
                        isHidden
                            ? widget.suffixIcon
                            : Icons.visibility_outlined,
                        size: 24,
                      ),
                    )
                  : null,
            ),
          ),
        ),
      ],
    );
  }
}
