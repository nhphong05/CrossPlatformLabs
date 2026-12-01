import 'package:flutter/material.dart';

class GenderSelectorCard extends StatelessWidget {
  const GenderSelectorCard({
    super.key,
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Material(
      color: selected ? colorScheme.primary : Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 17),
          child: Column(
            children: [
              Icon(
                icon,
                size: 38,
                color: selected ? Colors.white : const Color(0xFF77798D),
              ),
              const SizedBox(height: 5),
              Text(
                label,
                style: TextStyle(
                  color: selected ? Colors.white : const Color(0xFF77798D),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HeightInputCard extends StatelessWidget {
  const HeightInputCard({
    super.key,
    required this.height,
    required this.onChanged,
  });

  final double height;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return InputCard(
      child: Column(
        children: [
          const Text(
            'CHIỀU CAO',
            style: TextStyle(
              color: Color(0xFF85879A),
              fontSize: 12,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: 8),
          Text.rich(
            TextSpan(
              text: height.round().toString(),
              style: const TextStyle(
                color: Color(0xFF20213A),
                fontSize: 42,
                fontWeight: FontWeight.w800,
              ),
              children: const [
                TextSpan(
                  text: ' cm',
                  style: TextStyle(
                    color: Color(0xFF77798D),
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          Slider(
            value: height,
            min: 120,
            max: 220,
            divisions: 100,
            label: '${height.round()} cm',
            onChanged: onChanged,
          ),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('120 cm', style: TextStyle(color: Color(0xFF85879A))),
              Text('220 cm', style: TextStyle(color: Color(0xFF85879A))),
            ],
          ),
        ],
      ),
    );
  }
}

class ValueInputCard extends StatelessWidget {
  const ValueInputCard({
    super.key,
    required this.title,
    required this.value,
    required this.unit,
    required this.decrementKey,
    required this.incrementKey,
    required this.onDecrement,
    required this.onIncrement,
  });

  final String title;
  final String value;
  final String unit;
  final Key decrementKey;
  final Key incrementKey;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;

  @override
  Widget build(BuildContext context) {
    return InputCard(
      padding: const EdgeInsets.fromLTRB(12, 17, 12, 12),
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF85879A),
              fontSize: 12,
              fontWeight: FontWeight.w700,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text.rich(
              TextSpan(
                text: value,
                style: const TextStyle(
                  color: Color(0xFF20213A),
                  fontSize: 34,
                  fontWeight: FontWeight.w800,
                ),
                children: [
                  TextSpan(
                    text: ' $unit',
                    style: const TextStyle(
                      color: Color(0xFF77798D),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _RoundButton(
                key: decrementKey,
                icon: Icons.remove,
                label: 'Giảm $title',
                onPressed: onDecrement,
              ),
              const SizedBox(width: 12),
              _RoundButton(
                key: incrementKey,
                icon: Icons.add,
                label: 'Tăng $title',
                onPressed: onIncrement,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class InputCard extends StatelessWidget {
  const InputCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0C20213A),
            blurRadius: 16,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: label,
      button: true,
      child: Material(
        color: const Color(0xFFE9E7F8),
        shape: const CircleBorder(),
        child: InkWell(
          onTap: onPressed,
          customBorder: const CircleBorder(),
          child: SizedBox(
            width: 40,
            height: 40,
            child: Icon(icon, color: Theme.of(context).colorScheme.primary),
          ),
        ),
      ),
    );
  }
}
