


import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fruits_hub_dashboard/core/global/helper_functions.dart';
import 'package:fruits_hub_dashboard/core/global/input_validator/input_validator.dart';
import 'package:fruits_hub_dashboard/core/utils/app_colors.dart';
import 'package:fruits_hub_dashboard/core/widgets/custom_outlined_text_field_widget.dart';
import 'package:fruits_hub_dashboard/core/widgets/shared_button.dart';
import 'package:fruits_hub_dashboard/features/add_product/presentation/views/widgets/is_favourite_row.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../core/widgets/image_picker_widget.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {

  final GlobalKey<FormState> _formKey = GlobalKey();
  AutovalidateMode _formValidationMode= AutovalidateMode.disabled;
  num? _productPrice;
  String? _productName;
  String? _productCode;
  String? _productDescription;
  XFile? image;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 60,
        title: Text('Add Product',style: TextStyle(
          color: Colors.black,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),),
      ),
      body: SingleChildScrollView(
       child: Form(
         key: _formKey,
         autovalidateMode: _formValidationMode,
         child: Padding(
           padding: const EdgeInsets.symmetric(horizontal: 16),
           child: Column(
             children:
             [
               const SizedBox(height: 50,),
                CustomOutlinedTextField(
                    onSaved: (value)
                    {
                      _productName=value!;
                    },
                    validator: MyInputValidator.basicValidation,
                    hintText: 'Add Product',
                    keyBoardType: TextInputType.text),
                const SizedBox(height: 16,),
                CustomOutlinedTextField(
                   onSaved: (value)
                    {
                      _productPrice=num.parse(value!);
                    },
                   validator: MyInputValidator.basicValidation,
                   hintText: 'Add Price',
                   textFormatterList: [
                     FilteringTextInputFormatter.digitsOnly
                   ],
                   keyBoardType: TextInputType.number),
                const SizedBox(height: 16,),
                CustomOutlinedTextField(
                    onSaved: (value)
                    {
                      _productCode=value!.toLowerCase();
                    },
                   validator: MyInputValidator.basicValidation,
                   hintText: 'Add Code',
                   keyBoardType: TextInputType.text),
                const SizedBox(height: 16,),
                CustomOutlinedTextField(
                    onSaved: (value)
                    {
                      _productDescription=value!;
                    },
                   validator: MyInputValidator.basicValidation,
                   hintText: 'Add Description',
                   maxLines: 5,
                   keyBoardType: TextInputType.text),
               const SizedBox(height: 16,),
               ImagePickerWidget(
                 imagePath: image?.path,
                 onCameraTap: ()
                 {
                   imagePick(source: ImageSource.camera).then((value)
                   {
                     image=value;
                     setState((){});
                   }
      
                   );
                   Navigator.pop(context);
                 },
                 onGalleryTap: ()
                 {
                   imagePick(source: ImageSource.gallery).then((value)
                   {
                     image=value;
                     setState((){});
                   }
                   );
                   Navigator.pop(context);
      
                 },
                 onDeletePhotoTap: ()
                 {
                   image=null;
                   setState(() {});
                 },
               ),
               const SizedBox(height: 32,),
               IsFavouriteRow(),
               const SizedBox(height: 32,),
               SharedButton(
               btnText: 'Add Product',
               onPressedBtn: (){
                 if(image!=null)
                   {
                     if(_formKey.currentState!.validate())
                     {
                       _formKey.currentState!.save();
                     }
                     else
                     {
                       _formValidationMode=AutovalidateMode.onUserInteraction;
                       setState(() {
                       });
                     }
                   }
                   else
                   {
                     _buildErrorSnackBar(context);
                   }
               })
      
      
             ],
           ),
         ),
       ),
            ),
    );
  }

  void _buildErrorSnackBar(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:
    Text('Please add image for product!',style: TextStyle(
      color: Colors.white,
      fontSize: 16,
      fontWeight: FontWeight.bold,
    ),),
    showCloseIcon: true,
    backgroundColor: AppColors.primaryColor,
    duration: const Duration(seconds: 2),
    behavior: SnackBarBehavior.fixed,
    ),);
  }
}




