import 'package:material_ui/material_ui.dart';
import 'package:yellow_flowers/core/design_system.dart';
import 'package:yellow_flowers/features/garden/models/daily_mood.dart';

class ComfortPreferencePicker extends StatelessWidget {
  const ComfortPreferencePicker({
    super.key,
    required this.actions,
    required this.preferred,
    required this.onChanged,
  });

  final List<ComfortAction> actions;
  final ComfortAction? preferred;
  final ValueChanged<ComfortAction?>? onChanged;

  String _actionName(ComfortAction action) => switch (action) {
        ComfortAction.breathe => 'Hacer una pausa',
        ComfortAction.mandala => 'Colorear',
        ComfortAction.music => 'Escuchar música',
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final textStyle = theme.bodyMedium?.copyWith(color: PremiumDesign.cream);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: PremiumDesign.s8),
        Text('¿Qué gesto quieres ver primero?', style: textStyle),
        Text(
          'Opcional. La preferencia se guarda en este dispositivo.',
          style: theme.bodySmall?.copyWith(color: PremiumDesign.cream),
        ),
        DropdownButton<ComfortAction>(
          isExpanded: true,
          dropdownColor: PremiumDesign.darkSurface,
          iconEnabledColor: PremiumDesign.cream,
          style: textStyle,
          value: actions.contains(preferred) ? preferred : null,
          hint: Text('Sin preferencia', style: textStyle),
          items: [
            for (final action in actions)
              DropdownMenuItem(value: action, child: Text(_actionName(action))),
          ],
          onChanged: onChanged,
        ),
        if (preferred != null)
          TextButton(
            onPressed: onChanged == null ? null : () => onChanged!(null),
            child: Text('Quitar preferencia', style: textStyle),
          ),
      ],
    );
  }
}
