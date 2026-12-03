import 'package:bork_app/theme/app_dimensions.dart';
import 'package:flutter/material.dart';

class ChoiceOption<T extends Object> {
  final T value;
  final String label;
  final IconData? icon;

  const ChoiceOption({
    required this.value,
    required this.label,
    this.icon,
  });
}

class SingleChoiceField<T extends Object> extends StatelessWidget {
  final List<ChoiceOption<T>> options;
  final T? value;
  final ValueChanged<T> onChanged;
  final FormFieldValidator<T>? validator;
  final bool enabled;

  const SingleChoiceField({
    super.key,
    required this.options,
    required this.onChanged,
    this.value,
    this.validator,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return FormField<T>(
      key: ValueKey<T?>(value),
      initialValue: value,
      validator: validator,
      enabled: enabled,
      builder: (field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var index = 0; index < options.length; index++) ...[
              if (index > 0)
                const SizedBox(
                  height: AppDimensions.spacingM,
                ),
              _buildOption(
                context,
                option: options[index],
                isSelected: field.value == options[index].value,
                onTap: enabled
                    ? () {
                        field.didChange(options[index].value);
                        onChanged(options[index].value);
                      }
                    : null,
              ),
            ],
            if (field.hasError) ...[
              const SizedBox(
                height: AppDimensions.spacingS,
              ),
              Text(
                field.errorText!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.error,
                ),
              ),
            ],
          ],
        );
      },
    );
  }

  Widget _buildOption(
    BuildContext context, {
    required ChoiceOption<T> option,
    required bool isSelected,
    required VoidCallback? onTap,
  }) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final foregroundColor = !enabled
        ? theme.disabledColor
        : isSelected
            ? colors.primary
            : colors.onSurface;

    return Semantics(
      checked: isSelected,
      enabled: enabled,
      inMutuallyExclusiveGroup: true,
      child: Material(
        color: isSelected
            ? colors.primary.withValues(alpha: 0.12)
            : colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            AppDimensions.radiusLarge,
          ),
          side: BorderSide(
            color: isSelected ? colors.primary : colors.outlineVariant,
            width: isSelected
                ? AppDimensions.focusedBorderWidth
                : AppDimensions.borderWidth,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minHeight: AppDimensions.buttonHeight,
            ),
            child: Padding(
              padding: const EdgeInsets.all(
                AppDimensions.spacingL,
              ),
              child: Row(
                children: [
                  if (option.icon != null) ...[
                    Icon(
                      option.icon,
                      color: foregroundColor,
                    ),
                    const SizedBox(
                      width: AppDimensions.spacingM,
                    ),
                  ],
                  Expanded(
                    child: Text(
                      option.label,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: foregroundColor,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.normal,
                      ),
                    ),
                  ),
                  Icon(
                    isSelected
                        ? Icons.check_circle
                        : Icons.radio_button_unchecked,
                    color: foregroundColor,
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
