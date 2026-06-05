import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/addiction.dart';
import '../../models/user_profile.dart';

import '../../providers/user_provider.dart';

import '../../utils/constants.dart';
import '../../utils/age_calculator.dart';

class PersonalDataScreen extends StatefulWidget {
  const PersonalDataScreen({super.key});

  @override
  State<PersonalDataScreen> createState() =>
      _PersonalDataScreenState();
}

class _PersonalDataScreenState
    extends State<PersonalDataScreen> {

  final _formKey = GlobalKey<FormState>();

  final nameController =
      TextEditingController();

  final weightController =
      TextEditingController();

  final heightController =
      TextEditingController();

  DateTime? birthDate;

  int age = 0;

  final List<String> selectedDiseases = [];

  final List<String> selectedAddictions = [];

  Future<void> pickDate() async {

    final picked =
        await showDatePicker(
      context: context,
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      initialDate: DateTime(2000),
    );

    if (picked != null) {
      setState(() {
        birthDate = picked;
        age = AgeCalculator.calculate(
          picked,
        );
      });
    }
  }

  Future<void> saveUser() async {

    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (birthDate == null) {
      return;
    }

    final addictions =
        selectedAddictions.map(
      (e) => Addiction(
        name: e,
        sobrietyStartDate:
            DateTime.now(),
      ),
    ).toList();

    final profile = UserProfile(
      fullName: nameController.text,
      birthDate: birthDate!,
      age: age,
      weight: double.parse(
        weightController.text,
      ),
      height: double.parse(
        heightController.text,
      ),
      addictions: addictions,
      diseases: selectedDiseases,
    );

    await Provider.of<UserProvider>(
      context,
      listen: false,
    ).saveProfile(profile);

    if (!mounted) return;

    Navigator.pushReplacementNamed(
      context,
      '/home',
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Datos Personales',
        ),
      ),
      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [

              TextFormField(
                controller:
                    nameController,
                decoration:
                    const InputDecoration(
                  labelText:
                      'Nombre Completo',
                ),
                validator: (v) {
                  if (v == null ||
                      v.isEmpty) {
                    return 'Campo requerido';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              ElevatedButton(
                onPressed: pickDate,
                child: Text(
                  birthDate == null
                      ? 'Seleccionar fecha'
                      : '${birthDate!.day}/${birthDate!.month}/${birthDate!.year}',
                ),
              ),

              const SizedBox(height: 8),

              Text(
                'Edad: $age años',
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller:
                    weightController,
                keyboardType:
                    TextInputType.number,
                decoration:
                    const InputDecoration(
                  labelText:
                      'Peso (kg)',
                ),
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller:
                    heightController,
                keyboardType:
                    TextInputType.number,
                decoration:
                    const InputDecoration(
                  labelText:
                      'Estatura (cm)',
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                'Adicciones',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              ...AppConstants
                  .addictions
                  .map(
                (item) =>
                    CheckboxListTile(
                  value:
                      selectedAddictions
                          .contains(
                    item,
                  ),
                  title: Text(item),
                  onChanged: (
                    value,
                  ) {
                    setState(() {
                      if (value ==
                          true) {
                        selectedAddictions
                            .add(
                          item,
                        );
                      } else {
                        selectedAddictions
                            .remove(
                          item,
                        );
                      }
                    });
                  },
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'Enfermedades',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              ...AppConstants
                  .diseases
                  .map(
                (item) =>
                    CheckboxListTile(
                  value:
                      selectedDiseases
                          .contains(
                    item,
                  ),
                  title: Text(item),
                  onChanged: (
                    value,
                  ) {
                    setState(() {
                      if (value ==
                          true) {
                        selectedDiseases
                            .add(
                          item,
                        );
                      } else {
                        selectedDiseases
                            .remove(
                          item,
                        );
                      }
                    });
                  },
                ),
              ),

              const SizedBox(height: 20),

              FilledButton(
                onPressed:
                    saveUser,
                child: const Text(
                  'Guardar',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}