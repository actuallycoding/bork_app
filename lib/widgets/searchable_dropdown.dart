import 'package:bork_app/theme/app_content.dart';
import 'package:bork_app/theme/app_dimensions.dart';
import 'package:flutter/material.dart';

class DropdownOption {
  final String value;
  final String label;
  final List<String> aliases;

  const DropdownOption({
    required this.value,
    required this.label,
    this.aliases = const [],
  });

  factory DropdownOption.fromJson(Map<String, dynamic> json) {
    return DropdownOption(
      value: json['value'] as String,
      label: json['label'] as String,
      aliases: List<String>.unmodifiable(
        json['aliases'] as List? ?? const [],
      ),
    );
  }

  bool matches(String query) {
    final search = query.trim().toLowerCase();

    return label.toLowerCase().contains(search) ||
        value.toLowerCase().contains(search) ||
        aliases.any(
          (alias) => alias.toLowerCase().contains(search),
        );
  }
}

class SearchableDropdown extends StatelessWidget {
  final List<DropdownOption> options;
  final String? value;
  final String label;
  final String hint;
  final String searchHint;
  final IconData? prefixIcon;
  final ValueChanged<String> onChanged;
  final FormFieldValidator<String>? validator;
  final bool enabled;

  const SearchableDropdown({
    super.key,
    required this.options,
    required this.label,
    required this.onChanged,
    this.value,
    this.hint = selectionHint,
    this.searchHint = dropdownSearchHint,
    this.prefixIcon,
    this.validator,
    this.enabled = true,
  });

  DropdownOption? _findOption(String? value) {
    for (final option in options) {
      if (option.value == value) {
        return option;
      }
    }

    return null;
  }

  Future<DropdownOption?> _showOptions(
    BuildContext context,
    String? selectedValue,
  ) {
    String query = '';

    return showDialog<DropdownOption>(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            final filteredOptions =
                options.where((option) => option.matches(query)).toList();

            return Dialog(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: AppDimensions.dialogMaxWidth,
                  maxHeight: AppDimensions.dialogMaxHeight,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(AppDimensions.spacingL),
                  child: Column(
                    children: [
                      Text(
                        label,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: AppDimensions.spacingL),
                      TextField(
                        decoration: InputDecoration(
                          hintText: searchHint,
                          prefixIcon: const Icon(Icons.search),
                        ),
                        onChanged: (value) {
                          setState(() => query = value);
                        },
                      ),
                      const SizedBox(height: AppDimensions.spacingM),
                      Expanded(
                        child: filteredOptions.isEmpty
                            ? const Center(
                                child: Text(dropdownNoResults),
                              )
                            : ListView.builder(
                                itemCount: filteredOptions.length,
                                itemBuilder: (context, index) {
                                  final option = filteredOptions[index];

                                  return ListTile(
                                    title: Text(option.label),
                                    selected: option.value == selectedValue,
                                    trailing: option.value == selectedValue
                                        ? const Icon(Icons.check)
                                        : null,
                                    onTap: () {
                                      Navigator.of(context).pop(option);
                                    },
                                  );
                                },
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isEnabled = enabled && options.isNotEmpty;

    return FormField<String>(
      key: ValueKey(value),
      initialValue: value,
      validator: validator,
      enabled: isEnabled,
      builder: (field) {
        final selected = _findOption(field.value);

        return InkWell(
          onTap: !isEnabled
              ? null
              : () async {
                  final option = await _showOptions(
                    context,
                    field.value,
                  );

                  if (option == null || !context.mounted || !field.mounted) {
                    return;
                  }

                  field.didChange(option.value);
                  onChanged(option.value);
                },
          child: InputDecorator(
            isEmpty: selected == null,
            decoration: InputDecoration(
              labelText: label,
              floatingLabelBehavior: FloatingLabelBehavior.always,
              prefixIcon: prefixIcon == null ? null : Icon(prefixIcon),
              suffixIcon: const Icon(Icons.arrow_drop_down),
              errorText: field.errorText,
              enabled: isEnabled,
            ),
            child: Text(
              selected?.label ?? hint,
              style: selected == null
                  ? Theme.of(context).textTheme.bodyMedium
                  : Theme.of(context).textTheme.bodyLarge,
            ),
          ),
        );
      },
    );
  }
}
