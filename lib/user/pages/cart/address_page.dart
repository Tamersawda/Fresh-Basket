import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:groccery_app/user/providers/address_provider.dart';
import 'package:groccery_app/user/utils/app_color.dart';

class AddressPage extends ConsumerStatefulWidget {
  const AddressPage({super.key});

  @override
  ConsumerState<AddressPage> createState() => _AddressPageState();
}

class _AddressPageState extends ConsumerState<AddressPage> {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final houseController = TextEditingController();
  final streetController = TextEditingController();
  final cityController = TextEditingController();
  final pincodeController = TextEditingController();

  @override
  void initState() {
    super.initState();

    final existingAddress = ref.read(addressProvider);

    if (existingAddress != null) {
      nameController.text = existingAddress["name"];
      phoneController.text = existingAddress["phone"];
      houseController.text = existingAddress["house"];
      streetController.text = existingAddress["street"];
      cityController.text = existingAddress["city"];
      pincodeController.text = existingAddress["pincode"];
    }
  }

  void saveAddress() {
    ref.read(addressProvider.notifier).state = {
      "name": nameController.text,
      "phone": phoneController.text,
      "house": houseController.text,
      "street": streetController.text,
      "city": cityController.text,
      "pincode": pincodeController.text,
    };

    Navigator.pop(context);
  }

  InputDecoration field(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: AppColor.backgroundTextfieldColor,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(25),
        borderSide: BorderSide.none,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 1, 14, 26),
      body: Column(
        children: [
          const SizedBox(height: 50),
          Row(
            children: [
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(
                  Icons.arrow_back_ios_new,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 90),
              const Text(
                "Add Address",
                style: TextStyle(fontSize: 26, color: Colors.white),
              )
            ],
          ),
          const SizedBox(height: 20),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
              child: ListView(
                children: [
                  TextField(
                      controller: nameController,
                      decoration: field("Full Name")),
                  const SizedBox(height: 12),
                  TextField(
                      controller: phoneController,
                      decoration: field("Phone Number")),
                  const SizedBox(height: 12),
                  TextField(
                      controller: houseController,
                      decoration: field("House No")),
                  const SizedBox(height: 12),
                  TextField(
                      controller: streetController,
                      decoration: field("Street")),
                  const SizedBox(height: 12),
                  TextField(
                      controller: cityController, decoration: field("City")),
                  const SizedBox(height: 12),
                  TextField(
                      controller: pincodeController,
                      decoration: field("Pincode")),
                  const SizedBox(height: 25),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.mainTextColor,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: saveAddress,
                    child: const Text(
                      "Save Address",
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}