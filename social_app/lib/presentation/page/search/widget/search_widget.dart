import 'dart:async';
import 'package:flutter/material.dart';

class SearchWidget extends StatefulWidget {
  final void Function(String value)? onChanged;
  final TextEditingController? controller;

  const SearchWidget({
    super.key,
    this.onChanged,
    this.controller,
  });

  @override
  State<SearchWidget> createState() => _SearchWidgetState();
}

class _SearchWidgetState extends State<SearchWidget> {
  late final controller = widget.controller ?? TextEditingController();
  Timer? timer;

  @override
  Widget build(BuildContext context) {
    return SearchBar(
      controller: controller,
      onChanged: onTextChanged,
      hintText: 'Search...',
      backgroundColor: WidgetStatePropertyAll(
          Theme.of(context).colorScheme.surfaceContainer),
      shadowColor:
          WidgetStatePropertyAll(Theme.of(context).colorScheme.primary),
      elevation: const WidgetStatePropertyAll(0),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
      ),
      overlayColor: WidgetStatePropertyAll(
          Theme.of(context).colorScheme.surfaceContainer),
    );
  }

  void onTextChanged(String value) {
    timer?.cancel();
    timer = Timer(const Duration(milliseconds: 250), () {
      widget.onChanged?.call(controller.text);
    });
  }
}
