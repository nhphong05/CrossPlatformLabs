import 'package:flutter/material.dart';

import '../widgets/bmi_input_widgets.dart';

class BMIResultScreen extends StatelessWidget {
  const BMIResultScreen({
    super.key,
    required this.bmi,
    required this.height,
    required this.weight,
  });

  final double bmi;
  final double height;
  final int weight;

  String get _category {
    if (bmi < 18.5) return 'Thiếu cân';
    if (bmi < 25) return 'Bình thường';
    if (bmi < 30) return 'Thừa cân';
    return 'Béo phì';
  }

  Color get _categoryColor {
    if (bmi < 18.5) return const Color(0xFF3984C6);
    if (bmi < 25) return const Color(0xFF2D9B70);
    if (bmi < 30) return const Color(0xFFE29A32);
    return const Color(0xFFD95656);
  }

  String get _description {
    if (bmi < 18.5) {
      return 'BMI của bạn đang thấp hơn mức tham khảo. Hãy chú ý chế độ ăn và trao đổi với chuyên gia nếu cần.';
    }
    if (bmi < 25) {
      return 'BMI của bạn nằm trong khoảng tham khảo. Hãy duy trì thói quen ăn uống và vận động lành mạnh.';
    }
    if (bmi < 30) {
      return 'BMI của bạn cao hơn khoảng tham khảo. Cân bằng dinh dưỡng và vận động đều đặn có thể hữu ích.';
    }
    return 'BMI của bạn cao hơn đáng kể so với khoảng tham khảo. Hãy cân nhắc trao đổi với chuyên gia y tế.';
  }

  @override
  Widget build(BuildContext context) {
    final heightInMeters = height / 100;
    final healthyWeightMin = 18.5 * heightInMeters * heightInMeters;
    final healthyWeightMax = 24.9 * heightInMeters * heightInMeters;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'KẾT QUẢ BMI',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Kết quả của bạn',
                style: TextStyle(
                  color: Color(0xFF20213A),
                  fontSize: 27,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 20),
              InputCard(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Text(
                      _category.toUpperCase(),
                      style: TextStyle(
                        color: _categoryColor,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      bmi.toStringAsFixed(1),
                      key: const Key('bmi-result'),
                      style: const TextStyle(
                        color: Color(0xFF20213A),
                        fontSize: 76,
                        fontWeight: FontWeight.w800,
                        height: 1,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _description,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xFF77798D),
                        fontSize: 15,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Divider(),
                    const SizedBox(height: 12),
                    Text(
                      'Cân nặng tham khảo ở chiều cao này',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${healthyWeightMin.toStringAsFixed(1)} – '
                      '${healthyWeightMax.toStringAsFixed(1)} kg',
                      style: const TextStyle(
                        color: Color(0xFF20213A),
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Thông tin đầu vào: $weight kg · ${height.round()} cm',
                      style: const TextStyle(
                        color: Color(0xFF85879A),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              FilledButton(
                onPressed: () => Navigator.of(context).pop(),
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
                child: const Text('TÍNH LẠI'),
              ),
              const SizedBox(height: 10),
              const Text(
                'BMI chỉ mang tính tham khảo, không thay thế chẩn đoán y khoa.',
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
