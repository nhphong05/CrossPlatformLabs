import 'package:flutter/material.dart';

import '../widgets/bmi_input_widgets.dart';
import 'bmi_result_screen.dart';

class BMICalculatorScreen extends StatefulWidget {
  const BMICalculatorScreen({super.key});

  @override
  State<BMICalculatorScreen> createState() => _BMICalculatorScreenState();
}

class _BMICalculatorScreenState extends State<BMICalculatorScreen> {
  String _gender = 'Nam';
  double _height = 170;
  int _weight = 65;
  int _age = 25;

  void _calculateBMI() {
    final bmi = _weight / ((_height / 100) * (_height / 100));

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) =>
            BMIResultScreen(bmi: bmi, height: _height, weight: _weight),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'BMI CALCULATOR',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Tính chỉ số cơ thể',
                style: TextStyle(
                  color: Color(0xFF20213A),
                  fontSize: 27,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                'Nhập thông tin bên dưới để xem kết quả BMI của bạn.',
                style: TextStyle(color: Color(0xFF77798D), fontSize: 14),
              ),
              const SizedBox(height: 22),
              Row(
                children: [
                  Expanded(
                    child: GenderSelectorCard(
                      label: 'Nam',
                      icon: Icons.male,
                      selected: _gender == 'Nam',
                      onTap: () => setState(() => _gender = 'Nam'),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: GenderSelectorCard(
                      label: 'Nữ',
                      icon: Icons.female,
                      selected: _gender == 'Nữ',
                      onTap: () => setState(() => _gender = 'Nữ'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              HeightInputCard(
                height: _height,
                onChanged: (value) => setState(() => _height = value),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: ValueInputCard(
                      title: 'CÂN NẶNG',
                      value: '$_weight',
                      unit: 'kg',
                      decrementKey: const Key('weight-decrement'),
                      incrementKey: const Key('weight-increment'),
                      onDecrement: () {
                        if (_weight > 1) setState(() => _weight--);
                      },
                      onIncrement: () => setState(() => _weight++),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: ValueInputCard(
                      title: 'TUỔI',
                      value: '$_age',
                      unit: 'năm',
                      decrementKey: const Key('age-decrement'),
                      incrementKey: const Key('age-increment'),
                      onDecrement: () {
                        if (_age > 1) setState(() => _age--);
                      },
                      onIncrement: () => setState(() => _age++),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: _calculateBMI,
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(56),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                child: const Text('TÍNH CHỈ SỐ BMI'),
              ),
              const SizedBox(height: 12),
              const Text(
                'BMI là công cụ tham khảo dành cho người trưởng thành.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFF85879A), fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
