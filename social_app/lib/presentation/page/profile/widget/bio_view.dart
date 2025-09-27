import 'package:flutter/material.dart';

class BioView extends StatelessWidget {
  final String? text;

  const BioView({
    super.key,
    this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Bio',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
          ),
          const SizedBox(
            height: 10,
          ),
          Text(
            text ?? 'Empty bio...',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: text == null
                      ? Theme.of(context).colorScheme.onSurface.withOpacity(0.5)
                      : Theme.of(context).colorScheme.onSurface,
                  letterSpacing: 0.5,
                ),
          )
        ],
      ),
    );
  }
}
