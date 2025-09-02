import 'package:ecd/common/icons/logo/logo.dart';
import 'package:ecd/features/auth/controller/login/controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Get.find<AuthController>();
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.transparent,
          systemOverlayStyle: const SystemUiOverlayStyle(
              statusBarIconBrightness: Brightness.dark)),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              //logo
              LogoWidget.primaryLogo(),
              const SizedBox(height: 8),
              Text('Welcome!',
                  style: theme.textTheme.headlineLarge,
                  textAlign: TextAlign.center),
              const SizedBox(
                height: 4,
              ),
              Text('Please login to continue',
                  style: theme.textTheme.bodyMedium,
                  textAlign: TextAlign.center),
              const SizedBox(height: 28),
              Align(
                  alignment: Alignment.centerLeft,
                  child: Text("Email", style: theme.textTheme.bodyLarge)),
              const SizedBox(height: 8),
              TextField(
                controller: auth.emailCtrl,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  hintText: "you@example.com",
                  prefixIcon: Icon(Iconsax.user),
                ),
              ),
              const SizedBox(height: 16),
              Align(
                  alignment: Alignment.centerLeft,
                  child: Text("Password", style: theme.textTheme.bodyLarge)),
              const SizedBox(height: 8),
              Obx(() => TextField(
                    controller: auth.passwordCtrl,
                    obscureText: auth.obscurePassword.value,
                    decoration: InputDecoration(
                      hintText: "Enter your password",
                      prefixIcon: const Icon(Iconsax.lock),
                      suffixIcon: IconButton(
                        icon: Icon(auth.obscurePassword.value
                            ? Icons.visibility_off
                            : Icons.visibility),
                        onPressed: auth.toggleObscure,
                      ),
                    ),
                  )),
              const SizedBox(height: 8),
              Row(
                children: [
                  Obx(() => Checkbox(
                        value: auth.rememberMe.value,
                        onChanged: (_) => auth.toggleRemember(),
                      )),
                  const Text("Remember me"),
                  const Spacer(),
                  TextButton(
                    onPressed: () {},
                    child: const Text("Forgot password?"),
                  )
                ],
              ),
              const SizedBox(height: 18),
              Obx(() => SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed:
                          auth.isLoading.value ? null : () => auth.login(),
                      child: auth.isLoading.value
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor:
                                      AlwaysStoppedAnimation(Colors.white)),
                            )
                          : const Text("Login"),
                    ),
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
