import 'package:flutter/material.dart';
import 'package:flutter_application_1/model/tinput.dart';
import 'package:flutter_application_1/vm/diabetes_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Input extends ConsumerStatefulWidget {
  const Input({super.key});

  @override
  ConsumerState<Input> createState() => _InputState();
}

class _InputState extends ConsumerState<Input> {
  //  Property
  late TextEditingController blsController;
  late TextEditingController blpController;
  late TextEditingController pregController;
  late TextEditingController insulinController;
  late TextEditingController bmiController;
  late TextEditingController ageController;
  late TextEditingController famController;
  late TextEditingController sknController;

  @override
  void initState() {
    super.initState();
    blsController = TextEditingController();
    blpController = TextEditingController();
    pregController = TextEditingController();
    insulinController = TextEditingController();
    bmiController = TextEditingController();
    ageController = TextEditingController();
    famController = TextEditingController();
    sknController = TextEditingController();
  }

  @override
  void dispose() {
    blsController.dispose();
    blpController.dispose();
    pregController.dispose();
    insulinController.dispose();
    bmiController.dispose();
    ageController.dispose();
    famController.dispose();
    sknController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final diabetesState = ref.watch(diebityNotifierProvider);
    final notifier = ref.read(diebityNotifierProvider.notifier);
    String dresult = "";

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(title: const Text("당뇨 확인해보기"), centerTitle: true),
      body: SingleChildScrollView(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 20,
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Column(
          children: [
            _buildTextField("임신횟수", pregController),
            _buildTextField("혈당", blsController),
            _buildTextField("혈압", blpController),
            _buildTextField("피부 두께", sknController),
            _buildTextField("인슐린", insulinController),
            _buildTextField("BMI", bmiController),
            _buildTextField("가족력", famController),
            _buildTextField("나이", ageController),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: diabetesState.isLoading
                  ? null
                  : () async {
                      final totalInput = TotalInput(
                        preg: double.parse(pregController.text.trim()),
                        bls: double.parse(blsController.text.trim()),
                        blp: double.parse(blpController.text.trim()),
                        skin: double.parse(sknController.text.trim()),
                        insulin: double.parse(insulinController.text.trim()),
                        bmi: double.parse(bmiController.text.trim()),
                        fam: double.parse(famController.text.trim()),
                        age: double.parse(ageController.text.trim()),
                      );

                      final result = await notifier.insertInformation(
                        totalInput,
                      );

                      result == 0 ? dresult = "정상입니다" : dresult = "당뇨입니다.";
                      if (!context.mounted) return;

                      _snackBar(context, '결과: $dresult', Colors.blue);
                    },
              child: diabetesState.isLoading
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('입력'),
            ),
          ],
        ),
      ),
    );
  }

  // --- Widgets
  Widget _buildTextField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        onTapOutside: (event) => FocusScope.of(context).unfocus(),
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
        ),
      ),
    );
  }

  // --- Functions
  void _snackBar(BuildContext context, String str, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(str),
        duration: Duration(seconds: 5),
        backgroundColor: color,
      ),
    );
  }
} // class
