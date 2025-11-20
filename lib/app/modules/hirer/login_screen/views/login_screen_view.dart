import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:get/get.dart';
import 'package:nas_iii/app/modules/hirer/login_screen/views/screen/login_view_widget.dart';
import 'package:nas_iii/app/modules/hirer/login_screen/views/screen/signup_screen_widget.dart';
import 'package:nas_iii/presentation/widgets/auth_header.dart';
import '../controllers/login_screen_controller.dart';

class LoginScreenView extends GetView<LoginScreenController> {
  const LoginScreenView({super.key});

  @override
  Widget build(BuildContext context) {

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        systemNavigationBarColor: Colors.white,
        systemNavigationBarDividerColor: Colors.white,
        systemNavigationBarContrastEnforced: false,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          body: Column(
            children: [
              LogoHeaderCard(
                showCenterText: false,
                selectedTab: controller.selectedTab,
                onTabSelected: controller.onTabSelected,
              ),

              Expanded(
                child: PageView(
                  physics: const NeverScrollableScrollPhysics(),
                  controller: controller.pageController,
                  onPageChanged: (index) {
                    FocusScope.of(context).unfocus();
                    controller.onPageChanged(index);
                  },
                  children: [
                    LoginViewWidget(),
                    SignupViewWidget(uploadedIdFile: '', uploadedPhotoFile: ''),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
