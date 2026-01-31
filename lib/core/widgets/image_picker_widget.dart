



import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fruits_hub_dashboard/core/utils/app_assets.dart';
import 'package:fruits_hub_dashboard/core/utils/app_colors.dart';
import 'package:fruits_hub_dashboard/core/widgets/open_camera_or_galley_container.dart';

class ImagePickerWidget extends StatelessWidget {
  const ImagePickerWidget({
    super.key, this.imagePath,
    this.onGalleryTap,this.onCameraTap,
    this.onDeletePhotoTap,
    });

  final String? imagePath;
  final void Function()? onGalleryTap;
  final VoidCallback? onCameraTap;
  final void Function()? onDeletePhotoTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: ()
          {
            showDialog(context: context, builder: (_)=>OpenCameraOrGalleryContainer(
              onGalleryTap: onGalleryTap,
              onCameraTap: onCameraTap,
            ));
          },
          child: Container(
            width: MediaQuery.sizeOf(context).width,
            height: 130,
            decoration: BoxDecoration(
              border: Border.all(
                width: 1.3,
                color: Colors.grey,
              ),
              color: Colors.transparent,
              image: imagePath != null ?
              DecorationImage(image:FileImage(File(imagePath!)),fit: BoxFit.fill) : null,
            ),
            child: imagePath==null? Center(child: Icon(Icons.add_a_photo,size: 80,color: Colors.grey,),) : SizedBox.shrink(),
          ),
        ),
        imagePath!=null?
        SizedBox(height: 16,):SizedBox.shrink(),
        Visibility(
          visible: imagePath!=null,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children:
            [
              GestureDetector(
                onTap: onDeletePhotoTap,
                child: Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primaryColor
                  ),
                  child: Center(child: SvgPicture.asset(ImageConstants.trashIcon,color: AppColors.white,width: 20,height: 25,),),
                ),
              )
            ],
          ),
        )
      ],
    );
  }
}