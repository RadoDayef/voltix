import 'package:flutter/material.dart';
import 'package:flutter_math_fork/flutter_math.dart';
import 'package:voltix/core/extensions/context_extensions.dart';
import 'package:voltix/core/extensions/num_extensions.dart';

class DefinitionWidget extends StatelessWidget {
  final String definition;

  const DefinitionWidget(this.definition, {super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Column(
      children: [
        Container(
          width: .infinity,
          alignment: .center,
          padding: .all(context.responsive(16)),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: .circular(12),
          ),
          child: Math.tex(
            definition,
            mathStyle: .display,
            textStyle: TextStyle(fontSize: 18),
          ),
        ),
        context.responsive(12).vGap,
      ],
    );
  }
}
