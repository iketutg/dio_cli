import 'package:dio_cli/domain/entites/prediction_request.dart';
import 'package:dio_cli/presentation/viewmodel/prediction_view_model.dart';
import 'package:flutter/material.dart';

class PredictionFormPage extends StatefulWidget {
  final PredictionViewModel viewModel;

  const PredictionFormPage({super.key, required this.viewModel});

  @override
  State<PredictionFormPage> createState() => _PredictionFormPageState();
}

class _PredictionFormPageState extends State<PredictionFormPage> {
  DateTime? selectedDate;
  PredictionFocus? selectedFocus;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Zodiac Prediction')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Date Picker
            ListTile(
              title: Text(
                selectedDate == null
                    ? 'Select Date of Birth'
                    : selectedDate!.toIso8601String().split('T').first,
              ),
              trailing: const Icon(Icons.calendar_today),
              onTap: _pickDate,
            ),

            // Focus Dropdown
            DropdownButtonFormField<PredictionFocus>(
              initialValue: selectedFocus,
              hint: const Text('Select Focus'),
              items: PredictionFocus.values.map((focus) {
                return DropdownMenuItem(value: focus, child: Text(focus.name));
              }).toList(),
              onChanged: (value) {
                setState(() => selectedFocus = value);
              },
            ),

            const SizedBox(height: 20),

            // Submit
            ElevatedButton(onPressed: _submit, child: const Text('Submit')),

            const SizedBox(height: 20),

            // Result
            ValueListenableBuilder(
              valueListenable: widget.viewModel.state,
              builder: (context, state, _) {
                if (state is PredictionLoading) {
                  return const CircularProgressIndicator();
                }
                if (state is PredictionSuccess) {
                  return Column(
                    children: [
                      Text('Zodiac: ${state.result.zodiac}'),
                      const SizedBox(height: 8),
                      Text(state.result.prediction),
                    ],
                  );
                }
                if (state is PredictionError) {
                  return Text(state.message);
                }
                return const SizedBox();
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (date != null) {
      setState(() => selectedDate = date);
    }
  }

  void _submit() {
    if (selectedDate == null || selectedFocus == null) return;

    widget.viewModel.submit(PredictionRequest(dob: selectedDate!, focus: selectedFocus!));
  }
}
