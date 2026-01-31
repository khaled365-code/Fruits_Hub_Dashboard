


abstract class MyInputValidator
{

   static String? basicValidation(String? value)
   {
     if(value==null || value.isEmpty)
       {
         return 'This field is required';
       }
     return null;
   }







}



