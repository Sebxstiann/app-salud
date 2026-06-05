import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/addiction.dart';
import '../../models/user_profile.dart';

import '../../providers/user_provider.dart';

import '../../utils/constants.dart';
import '../../utils/age_calculator.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({
    super.key,
  });

  @override
  State<SettingsScreen> createState() =>
      _SettingsScreenState();
}

class _SettingsScreenState
    extends State<SettingsScreen> {

  final formKey =
      GlobalKey<FormState>();

  final nameController =
      TextEditingController();

  final weightController =
      TextEditingController();

  final heightController =
      TextEditingController();

  DateTime? birthDate;

  int age = 0;

  List<String> selectedDiseases = [];

  List<String> selectedAddictions = [];

  bool loaded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (loaded) return;

    final profile =
        Provider.of<UserProvider>(
      context,
      listen: false,
    ).profile;

    if (profile != null) {

      nameController.text =
          profile.fullName;

      weightController.text =
          profile.weight.toString();

      heightController.text =
          profile.height.toString();

      birthDate =
          profile.birthDate;

      age = profile.age;

      selectedDiseases =
          List.from(
        profile.diseases,
      );

      selectedAddictions =
          profile.addictions
              .map(
                (e) => e.name,
              )
              .toList();
    }

    loaded = true;
  }

  Future<void> pickDate() async {

    final picked =
        await showDatePicker(
      context: context,
      firstDate:
          DateTime(1950),
      lastDate:
          DateTime.now(),
      initialDate:
          birthDate ??
              DateTime(2000),
    );

    if (picked != null) {

      setState(() {

        birthDate =
            picked;

        age =
            AgeCalculator
                .calculate(
          picked,
        );
      });
    }
  }

  Future<void> saveChanges() async {

  if (!formKey.currentState!.validate()) {
    return;
  }

  if (birthDate == null) {
    return;
  }

  final currentProfile =
      Provider.of<UserProvider>(
        context,
        listen: false,
      ).profile;

  final List<Addiction> addictions = [];

  for (final addictionName
      in selectedAddictions) {

    Addiction? existing;

    if (currentProfile != null) {

      try {
        existing =
            currentProfile.addictions
                .firstWhere(
          (element) =>
              element.name ==
              addictionName,
        );
      } catch (_) {
        existing = null;
      }
    }

    addictions.add(
      Addiction(
        name: addictionName,
        sobrietyStartDate:
            existing?.sobrietyStartDate ??
                DateTime.now(),
      ),
    );
  }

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
  ).updateProfile(profile);

  if (!mounted) return;

  ScaffoldMessenger.of(context)
      .showSnackBar(
    const SnackBar(
      content: Text(
        'Datos actualizados',
      ),
    ),
  );

  Navigator.pop(context);
}

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title:
            const Text(
          'Configuración',
        ),
      ),

      body:
          SingleChildScrollView(
        padding:
            const EdgeInsets.all(
          16,
        ),

        child: Form(
          key: formKey,

          child: Column(
            children: [

              TextFormField(
                controller:
                    nameController,

                decoration:
                    const InputDecoration(
                  labelText:
                      'Nombre',
                ),
              ),

              const SizedBox(
                height: 16,
              ),

              ElevatedButton(
                onPressed:
                    pickDate,

                child: Text(
                  birthDate ==
                          null
                      ? 'Seleccionar fecha'
                      : '${birthDate!.day}/${birthDate!.month}/${birthDate!.year}',
                ),
              ),

              const SizedBox(
                height: 8,
              ),

              Text(
                'Edad: $age años',
              ),

              const SizedBox(
                height: 16,
              ),

              TextFormField(
                controller:
                    weightController,

                keyboardType:
                    TextInputType.number,

                decoration:
                    const InputDecoration(
                  labelText:
                      'Peso',
                ),
              ),

              const SizedBox(
                height: 16,
              ),

              TextFormField(
                controller:
                    heightController,

                keyboardType:
                    TextInputType.number,

                decoration:
                    const InputDecoration(
                  labelText:
                      'Estatura',
                ),
              ),

              const SizedBox(
                height: 24,
              ),

              const Text(
                'Adicciones',
                style:
                    TextStyle(
                  fontSize: 18,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              ...AppConstants
                  .addictions
                  .map(
                (item) {

                  return CheckboxListTile(
                    value:
                        selectedAddictions
                            .contains(
                      item,
                    ),

                    title:
                        Text(
                      item,
                    ),

                    onChanged:
                        (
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
                  );
                },
              ),

              const SizedBox(
                height: 20,
              ),

              const Text(
                'Enfermedades',
                style:
                    TextStyle(
                  fontSize: 18,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              ...AppConstants
                  .diseases
                  .map(
                (item) {

                  return CheckboxListTile(
                    value:
                        selectedDiseases
                            .contains(
                      item,
                    ),

                    title:
                        Text(
                      item,
                    ),

                    onChanged:
                        (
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
                  );
                },
              ),

              const SizedBox(
                height: 20,
              ),

              SizedBox(
                width:
                    double.infinity,

                child:
                    FilledButton(
                  onPressed:
                      saveChanges,

                  child:
                      const Text(
                    'Guardar cambios',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}