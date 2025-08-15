import 'package:flutter/material.dart';

class CategoryButton extends StatefulWidget {
  final String label;
  final String iconPath;
  final bool initiallySelected;
  final Function(bool)? onSelected; // true jika aktif, false jika nonaktif

  const CategoryButton(
    this.label,
    this.iconPath,
    this.initiallySelected, {
    super.key,
    this.onSelected,
  });

  @override
  State<CategoryButton> createState() => _CategoryButtonState();
}

class _CategoryButtonState extends State<CategoryButton> {
  late bool _isSelected;

  @override
  void initState() {
    super.initState();
    _isSelected = widget.initiallySelected;
  }

  void _handleTap() {
    setState(() {
      _isSelected = !_isSelected; // toggle
    });
    widget.onSelected?.call(_isSelected);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _handleTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: _isSelected ? Colors.black : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Image.asset(
              widget.iconPath,
              width: 16,
              height: 16,
              color: _isSelected ? Colors.white : Colors.black,
            ),
            const SizedBox(width: 6),
            Text(
              widget.label,
              style: TextStyle(
                color: _isSelected ? Colors.white : Colors.black,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
