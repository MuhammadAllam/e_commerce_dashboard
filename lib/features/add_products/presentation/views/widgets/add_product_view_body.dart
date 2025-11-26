import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/helper_functions/helper_functions.dart';
import '../../../../../core/ui/toast.dart';
import '../../../../../core/ui/widgets/custom_button.dart';
import '../../../../../core/ui/widgets/custom_text_form_field.dart';
import '../../../../../core/utils/regular_expressions.dart';
import '../../../domain/entities/product_entity.dart';
import '../../cubit/add_product_cubit.dart';
import 'custom_checkbox.dart';
import 'pick_image_widget.dart';

class AddProductViewBody extends StatefulWidget {
  const AddProductViewBody({super.key});

  @override
  State<AddProductViewBody> createState() => _AddProductViewBodyState();
}

class _AddProductViewBodyState extends State<AddProductViewBody> {
  final _formKey = GlobalKey<FormState>();
  var _autovalidateMode = AutovalidateMode.disabled;

  late String name, code, description;
  late double price;
  late int expirationMonths, numberOfCalories, caloriesUnitAmount, ratingCount;
  bool isFeatured = false, isOrganic = false;
  File? image;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(8.0),
      child: Form(
        key: _formKey,
        autovalidateMode: _autovalidateMode,
        child: Column(
          spacing: 16,
          children: [
            CustomTextFormField(
              onChanged: (value) => name = value,
              labelText: 'Name',
            ),
            CustomTextFormField(
              onChanged: (value) => price = double.tryParse(value) ?? 0,
              labelText: 'Price',
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.allow(priceRegex)],
            ),
            CustomTextFormField(
              onChanged: (value) => code = value.toLowerCase(),
              labelText: 'Code',
            ),
            CustomTextFormField(
              onChanged: (value) => description = value,
              labelText: 'Description',
              maxLines: 5,
            ),
            CustomTextFormField(
              onChanged: (value) => ratingCount = int.tryParse(value) ?? 0,
              labelText: 'Rating Count',
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            ),
            CustomTextFormField(
              onChanged: (value) => expirationMonths = int.tryParse(value) ?? 0,
              labelText: 'Expiration Months',
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            ),
            CustomTextFormField(
              onChanged: (value) => numberOfCalories = int.tryParse(value) ?? 0,
              labelText: 'Number of Calories',
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            ),
            CustomTextFormField(
              onChanged: (value) =>
                  caloriesUnitAmount = int.tryParse(value) ?? 0,
              labelText: 'Calories Unit Amount',
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            ),
            CustomCheckbox(
              title: 'Is Featured',
              onChanged: (value) => isFeatured = value,
            ),
            CustomCheckbox(
              title: 'Is Organic',
              onChanged: (value) => isOrganic = value,
            ),
            PickImageWidget(
              onPicked: (file) async {
                if (file != null) image = await getCopyOf(file);
              },
            ),
            CustomButton(
              text: 'Add Product',
              onPressed: () {
                if (image == null) {
                  showErrorToast(message: 'Please select an image');
                  return;
                }

                if (_formKey.currentState!.validate() && image != null) {
                  _formKey.currentState!.save();
                  var product = ProductEntity(
                    name: name,
                    code: code,
                    description: description,
                    price: price,
                    isFeatured: isFeatured,
                    image: image!,
                    ratingCount: ratingCount,
                    expirationMonths: expirationMonths,
                    isOrganic: isOrganic,
                    numberOfCalories: numberOfCalories,
                    caloriesUnitAmount: caloriesUnitAmount,
                    reviews: [],
                  );

                  context.read<AddProductCubit>().addProduct(product);
                } else {
                  _autovalidateMode = AutovalidateMode.always;
                  setState(() {});
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
