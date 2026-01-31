




import 'package:flutter/material.dart';
import 'package:fruits_hub_dashboard/core/utils/app_assets.dart';
import 'package:fruits_hub_dashboard/core/utils/app_colors.dart';

class OpenCameraOrGalleryContainer extends StatelessWidget {
  const OpenCameraOrGalleryContainer({super.key, this.onGalleryTap, this.onCameraTap});

  final Function()? onGalleryTap;
  final Function()? onCameraTap;


  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: double.infinity,
            height: 60,
            decoration: BoxDecoration(
                gradient: LinearGradient(
                    colors: [
                      Color(0xfff09147),
                      Color(0xffebb551),
                    ],
                    begin: AlignmentDirectional.topCenter,
                    end: AlignmentDirectional.bottomCenter

                )
            ),
            child: Padding(
              padding: EdgeInsetsDirectional.only(start: 15,top: 15),
              child: Text('Complete Action using',style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.white,
              ),),
            ),
          ),
          Container(
            width: double.infinity,
            height: 130,
            decoration: BoxDecoration(
              color: AppColors.cFFE6CA,
            ),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap:onGalleryTap,
                    child: Container(
                      decoration: BoxDecoration(
                          color: AppColors.white,
                          gradient: LinearGradient(
                              colors: [
                                Color(0xffa0b09d),
                                Color(0xff628e9c),
                              ],
                              begin: AlignmentDirectional.topCenter,
                              end: AlignmentDirectional.bottomCenter
                          )
                      ),
                      child: Column(
                        children: [
                          SizedBox(height: 20,),
                          SizedBox(
                              width: 50,
                              height: 50,
                              child: Image.asset(ImageConstants.galleryAndroidImage)),
                          SizedBox(height: 7,),
                          Text('Gallery',style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: onCameraTap,
                    child: Container(
                      decoration:  BoxDecoration(
                        color: AppColors.white,
                      ),
                      child: Column(
                        children:
                        [
                          SizedBox(height: 20,),
                          SizedBox(
                              width: 50,
                              height: 50,
                              child: Image.asset(ImageConstants.cameraAndroidImage)),
                          SizedBox(height: 7,),
                          Text('Camera',style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

          ),
        ],
      ),

    );
  }
}