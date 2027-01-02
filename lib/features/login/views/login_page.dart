
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/app_colors.dart';
import '../../dashboard/widgets/main_shell.dart';

class LoginPage extends StatefulWidget {
  final VoidCallback? onLogin;
  final VoidCallback? onBiometricLogin;

  const LoginPage({super.key, this.onLogin, this.onBiometricLogin});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _codeController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _codeController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();

    if (widget.onLogin != null) {
      widget.onLogin!();
      return;
    }

    // DEMO ONLY: codes starting with "BM" open BM data, all others staff.
    // Later, take this from the login API response.
    final isBm = _codeController.text.trim().toUpperCase().startsWith('BM');

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => MainShell(isBm: isBm)),
    );
  }

  TextStyle _text(double size, {FontWeight? weight, Color? color}) => TextStyle(
    fontSize: size.sp,
    fontWeight: weight,
    color: color ?? Appcolors.bodytext,
  );

  OutlineInputBorder _border(Color color, [double width = 1]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(30.r),
        borderSide: BorderSide(color: color, width: width),
      );

  InputDecoration _decoration(String hint, IconData icon, {Widget? suffix}) =>
      InputDecoration(
        hintText: hint,
        hintStyle: _text(13, color: Appcolors.grey),
        prefixIcon: Icon(icon, size: 18.sp, color: Appcolors.mainyellow),
        suffixIcon: suffix,
        filled: true,
        fillColor: Colors.white,
        contentPadding:
        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
        enabledBorder: _border(Appcolors.border),
        focusedBorder: _border(Appcolors.mainyellow, 1.5),
        errorBorder: _border(Colors.red),
        focusedErrorBorder: _border(Colors.red, 1.5),
      );

  Widget _divider() => Row(
    children: [
      const Expanded(child: Divider(color: Appcolors.darkyellow)),
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 18.w),
        child: Text('Or', style: _text(12, color: Appcolors.grey)),
      ),
      const Expanded(child: Divider(color: Appcolors.darkyellow)),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.background,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [
              Appcolors.darkyellow.withValues(alpha: 0.45),
              Appcolors.background,
            ],
            stops: const [0.0, 0.45],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 24.h),
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: 390.w),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'boCHE',
                        textAlign: TextAlign.center,
                        style: _text(30, weight: FontWeight.w900),
                      ),
                      Text(
                        'OLD GOLD TRANSFER',
                        textAlign: TextAlign.center,
                        style: _text(22,
                            weight: FontWeight.w900,
                            color: Appcolors.mainyellow),
                      ),
                      SizedBox(height: 30.h),
                      Text(
                        'Welcome Back',
                        textAlign: TextAlign.center,
                        style: _text(16, weight: FontWeight.w600),
                      ),
                      SizedBox(height: 16.h),
                      TextFormField(
                        controller: _codeController,
                        textInputAction: TextInputAction.next,
                        style: _text(14),
                        decoration: _decoration(
                            'Enter Employee Code', Icons.person_outline),
                        validator: (v) => v == null || v.trim().isEmpty
                            ? 'Please enter employee code'
                            : null,
                      ),
                      SizedBox(height: 18.h),
                      TextFormField(
                        controller: _passwordController,
                        obscureText: _obscure,
                        textInputAction: TextInputAction.done,
                        onFieldSubmitted: (_) => _submit(),
                        style: _text(14),
                        decoration: _decoration(
                          'Enter Your Password',
                          Icons.lock_outline,
                          suffix: IconButton(
                            onPressed: () =>
                                setState(() => _obscure = !_obscure),
                            icon: Icon(
                              _obscure
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              size: 18.sp,
                              color: Appcolors.mainyellow,
                            ),
                          ),
                        ),
                        validator: (v) => v == null || v.trim().isEmpty
                            ? 'Please enter password'
                            : null,
                      ),
                      SizedBox(height: 22.h),
                      SizedBox(
                        height: 44.h,
                        child: ElevatedButton(
                          onPressed: _submit,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Appcolors.mainyellow,
                            foregroundColor: Appcolors.bodytext,
                            elevation: 0,
                            shape: const StadiumBorder(),
                          ),
                          child: Text('Login',
                              style: _text(15, weight: FontWeight.w700)),
                        ),
                      ),
                      SizedBox(height: 14.h),
                      _divider(),
                      SizedBox(height: 8.h),
                      TextButton.icon(
                        onPressed: widget.onBiometricLogin ?? () {},
                        icon: Icon(Icons.fingerprint,
                            size: 27.sp, color: Appcolors.mainyellow),
                        label: Text('Login with Biometrics',
                            style: _text(15, weight: FontWeight.w600)),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}




// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import '../../../core/constants/app_colors.dart';
// import '../../dashboard/widgets/main_shell.dart';
//
//
// class LoginPage extends StatefulWidget {
//   final VoidCallback? onLogin;
//   final VoidCallback? onBiometricLogin;
//
//   const LoginPage({super.key, this.onLogin, this.onBiometricLogin});
//
//   @override
//   State<LoginPage> createState() => _LoginPageState();
// }
//
// class _LoginPageState extends State<LoginPage> {
//   final _formKey = GlobalKey<FormState>();
//   final _codeController = TextEditingController();
//   final _passwordController = TextEditingController();
//   bool _obscure = true;
//   String _role = 'staff';
//
//   @override
//   void dispose() {
//     _codeController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }
//
//   void _submit() {
//     if (!_formKey.currentState!.validate()) return;
//     FocusScope.of(context).unfocus();
//
//     if (widget.onLogin != null) {
//       widget.onLogin!();
//     } else {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => MainShell(isBm: _role == 'bm')),
//       );
//     }
//   }
//
//   TextStyle _text(double size, {FontWeight? weight, Color? color}) => TextStyle(
//     fontSize: size.sp,
//     fontWeight: weight,
//     color: color ?? Appcolors.bodytext,
//   );
//
//   OutlineInputBorder _border(Color color, [double width = 1]) =>
//       OutlineInputBorder(
//         borderRadius: BorderRadius.circular(30.r),
//         borderSide: BorderSide(color: color, width: width),
//       );
//
//   InputDecoration _decoration(String hint, IconData icon, {Widget? suffix}) =>
//       InputDecoration(
//         hintText: hint,
//         hintStyle: _text(13, color: Appcolors.grey),
//         prefixIcon: Icon(icon, size: 18.sp, color: Appcolors.mainyellow),
//         suffixIcon: suffix,
//         filled: true,
//         fillColor: Colors.white,
//         contentPadding:
//         EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
//         enabledBorder: _border(Appcolors.border),
//         focusedBorder: _border(Appcolors.mainyellow, 1.5),
//         errorBorder: _border(Colors.red),
//         focusedErrorBorder: _border(Colors.red, 1.5),
//       );
//
//   Widget _divider() => Row(
//     children: [
//       const Expanded(child: Divider(color: Appcolors.darkyellow)),
//       Padding(
//         padding: EdgeInsets.symmetric(horizontal: 18.w),
//         child: Text('Or', style: _text(12, color: Appcolors.grey)),
//       ),
//       const Expanded(child: Divider(color: Appcolors.darkyellow)),
//     ],
//   );
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Appcolors.background,
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topRight,
//             end: Alignment.bottomLeft,
//             colors: [
//               Appcolors.darkyellow.withValues(alpha: 0.45),
//               Appcolors.background,
//             ],
//             stops: const [0.0, 0.45],
//           ),
//         ),
//         child: SafeArea(
//           child: Center(
//             child: SingleChildScrollView(
//               padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 24.h),
//               child: ConstrainedBox(
//                 constraints: BoxConstraints(maxWidth: 390.w),
//                 child: Form(
//                   key: _formKey,
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.stretch,
//                     children: [
//                       Text(
//                         'boCHE',
//                         textAlign: TextAlign.center,
//                         style: _text(30, weight: FontWeight.w900),
//                       ),
//                       Text(
//                         'OLD GOLD TRANSFER',
//                         textAlign: TextAlign.center,
//                         style: _text(22,
//                             weight: FontWeight.w900,
//                             color: Appcolors.mainyellow),
//                       ),
//                       SizedBox(height: 30.h),
//                       Text(
//                         'Welcome Back',
//                         textAlign: TextAlign.center,
//                         style: _text(16, weight: FontWeight.w600),
//                       ),
//                       SizedBox(height: 16.h),
//                       // TEMPORARY: remove once the role comes from the API
//                       SegmentedButton<String>(
//                         segments: const [
//                           ButtonSegment(value: 'staff', label: Text('Staff')),
//                           ButtonSegment(value: 'bm', label: Text('BM')),
//                         ],
//                         selected: {_role},
//                         onSelectionChanged: (value) =>
//                             setState(() => _role = value.first),
//                         style: SegmentedButton.styleFrom(
//                           backgroundColor: Colors.white,
//                           foregroundColor: Appcolors.bodytext,
//                           selectedBackgroundColor: Appcolors.mainyellow,
//                           selectedForegroundColor: Appcolors.bodytext,
//                           side: const BorderSide(color: Appcolors.border),
//                         ),
//                       ),
//                       SizedBox(height: 18.h),
//                       TextFormField(
//                         controller: _codeController,
//                         textInputAction: TextInputAction.next,
//                         style: _text(14),
//                         decoration: _decoration(
//                             'Enter Employee Code', Icons.person_outline),
//                         validator: (v) => v == null || v.trim().isEmpty
//                             ? 'Please enter employee code'
//                             : null,
//                       ),
//                       SizedBox(height: 18.h),
//                       TextFormField(
//                         controller: _passwordController,
//                         obscureText: _obscure,
//                         textInputAction: TextInputAction.done,
//                         onFieldSubmitted: (_) => _submit(),
//                         style: _text(14),
//                         decoration: _decoration(
//                           'Enter Your Password',
//                           Icons.lock_outline,
//                           suffix: IconButton(
//                             onPressed: () =>
//                                 setState(() => _obscure = !_obscure),
//                             icon: Icon(
//                               _obscure
//                                   ? Icons.visibility_off
//                                   : Icons.visibility,
//                               size: 18.sp,
//                               color: Appcolors.mainyellow,
//                             ),
//                           ),
//                         ),
//                         validator: (v) => v == null || v.trim().isEmpty
//                             ? 'Please enter password'
//                             : null,
//                       ),
//                       SizedBox(height: 22.h),
//                       SizedBox(
//                         height: 44.h,
//                         child: ElevatedButton(
//                           onPressed: _submit,
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Appcolors.mainyellow,
//                             foregroundColor: Appcolors.bodytext,
//                             elevation: 0,
//                             shape: const StadiumBorder(),
//                           ),
//                           child: Text('Login',
//                               style: _text(15, weight: FontWeight.w700)),
//                         ),
//                       ),
//                       SizedBox(height: 14.h),
//                       _divider(),
//                       SizedBox(height: 8.h),
//                       TextButton.icon(
//                         onPressed: widget.onBiometricLogin ?? () {},
//                         icon: Icon(Icons.fingerprint,
//                             size: 27.sp, color: Appcolors.mainyellow),
//                         label: Text('Login with Biometrics',
//                             style: _text(15, weight: FontWeight.w600)),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
