import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:hooha/utils/common/custom_app_bar.dart';
import 'package:hooha/utils/common/custom_elevated_button.dart';
import 'package:hooha/utils/constants/app_colors.dart';
import 'package:hooha/utils/constants/app_images.dart';
import 'package:hooha/utils/constants/app_sizer.dart';
import 'package:hooha/utils/customTexts/my_sf_text.dart'; // Assuming MySFText is defined
import '../../../../utils/common/my_text_field.dart';
import '../../../../utils/constants/app_svg.dart';
import '../../../../utils/customTexts/my_text.dart';
import '../../../registrations/controller/hobbies_controller.dart';
import '../../../registrations/view/widget/custom_floating_action_button.dart';
import '../../../registrations/view/widget/custom_unbounded_textfield.dart';
import '../../../registrations/view/widget/custom_wrap_clips.dart';
import '../../controller/update_hobbies_controller.dart';
import '../widgets/custom_update_hobies_clip.dart';

class UpdatePersonalDetailsScreen extends StatefulWidget {
  @override
  State<UpdatePersonalDetailsScreen> createState() => _UpdatePersonalDetailsScreenState();
}

class _UpdatePersonalDetailsScreenState extends State<UpdatePersonalDetailsScreen> {

  late TextEditingController firstNameController;
  late TextEditingController lastNameController;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  @override
  void initState() {
    super.initState();

    firstNameController = TextEditingController();
    lastNameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    passwordController.text = "123456";
  }


  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;



    RxBool obscurePassword = true.obs;
    RxBool obscureConfirmPassword = true.obs;



    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(title: "", context: context, isBackIcon: true),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.05,),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  MySFText(
                    text: "Personal Details",
                    fontSize: AppSizer.fontSize22,
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ],
              ),
              SizedBox(height: AppSizer.vertical5),
              MySFText(
                text: "Select all that describe you so we can match your profile with like-minded people and show you relevant connections.",
                fontSize: AppSizer.fontSize14,
                color: AppColors.white,
              ),
              SizedBox(height: AppSizer.vertical10),
              MyTextFiled(
                controller: firstNameController,
                hintText: "Jason",
                title: "First Name",
              ),
          
              SizedBox(height: AppSizer.vertical15),
          
              // Confirm Password field
              MyTextFiled(
                controller: lastNameController,
                hintText: "Carter",
                title: "Last Name",
                onTap: () {
                  setState(() {
          
                  });
                },
              ),
          
              SizedBox(height: AppSizer.vertical15),
          
              MyTextFiled(
                controller: emailController,
                hintText: "jason.carter@example.com",
                title: "Email address",
              ),
          
              SizedBox(height: AppSizer.vertical15),
          
              // Confirm Password field
              MyTextFiled(
                controller: passwordController,
                hintText: "",
                title: "Password",
                isPassword: true,
                onTap: () {
                  setState(() {
                    obscurePassword.value =
                    !obscurePassword.value;
                  });
                },
              ),
          
              SizedBox(height: height*0.1),
          

              CustomElevatedButton(text: "Submit", onPressed: (){
                Navigator.pop(context);
              }),

            ],
          ),
        ),
      ),

    );
  }
}


