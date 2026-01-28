import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:olearis_test/core/constants/ui_constants.dart';
import 'package:olearis_test/core/navigation_service.dart';
import 'package:olearis_test/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:olearis_test/features/auth/presentation/bloc/auth_event.dart';
import 'package:olearis_test/features/auth/presentation/bloc/auth_state.dart';
import 'package:olearis_test/features/items/presentation/pages/items_page.dart';
import 'package:olearis_test/gen/assets.gen.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  static const _logoWithoutKeyboardRatio = 0.3;
  static const _logoWithKeyboardRatio = 0.2;
  final _loginController = TextEditingController();
  final _passwordController = TextEditingController();
  final _loginFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();

  bool _isLoginFocused = false;
  bool _isPasswordFocused = false;

  bool get _isKeyboardVisible => _isLoginFocused || _isPasswordFocused;

  bool get _isFormValid => _loginController.text.trim().isNotEmpty && _passwordController.text.trim().isNotEmpty;

  @override
  void initState() {
    super.initState();
    _loginController.addListener(() => setState(() {}));
    _passwordController.addListener(() => setState(() {}));
    _loginFocusNode.addListener(() => setState(() => _isLoginFocused = _loginFocusNode.hasFocus));
    _passwordFocusNode.addListener(() => setState(() => _isPasswordFocused = _passwordFocusNode.hasFocus));
  }

  void _handleLogin() {
    if (_isFormValid) {
      context.read<AuthBloc>().add(LoginSubmitted());
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.sizeOf(context).height;
    final keyboardHeight = MediaQuery.viewInsetsOf(context).bottom;

    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthSuccess) {
          NavigationService.toScreen(context, ItemsPage());
        }
      },
      builder: (context, state) {
        return GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Scaffold(
            resizeToAvoidBottomInset: true,
            appBar: AppBar(title: const Text('Sign In')),
            body: SingleChildScrollView(
              physics: AlwaysScrollableScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: screenHeight - kToolbarHeight - keyboardHeight - MediaQuery.paddingOf(context).top,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: UiConstants.mediumPadding),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          AnimatedContainer(
                            height:
                                screenHeight *
                                (_isKeyboardVisible ? _logoWithKeyboardRatio : _logoWithoutKeyboardRatio),
                            duration: Duration(milliseconds: 200),
                            child: Assets.images.olearisLogo.image(height: 100),
                          ),
                          TextField(
                            controller: _loginController,
                            focusNode: _loginFocusNode,
                            style: Theme.of(context).textTheme.bodyLarge,
                            enabled: state is! AuthLoading,
                            textInputAction: TextInputAction.next,
                            decoration: InputDecoration(
                              labelText: 'Login',
                              floatingLabelBehavior: FloatingLabelBehavior.auto,
                            ),
                          ),
                          TextField(
                            controller: _passwordController,
                            focusNode: _passwordFocusNode,
                            style: Theme.of(context).textTheme.bodyLarge,
                            enabled: state is! AuthLoading,
                            textInputAction: TextInputAction.done,
                            decoration: InputDecoration(
                              labelText: 'Password',
                              floatingLabelBehavior: FloatingLabelBehavior.auto,
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: UiConstants.mediumPadding,),
                        child: ElevatedButton(
                          onPressed: _isFormValid ? _handleLogin : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                            disabledBackgroundColor: Colors.grey[300],
                            disabledForegroundColor: Colors.grey,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(UiConstants.smallBorderRadius),
                            ),
                            elevation: 3,
                            minimumSize: Size(120, 40),
                          ),
                          child: state is AuthLoading
                              ? SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                                )
                              : Text('Continue'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _loginController.dispose();
    _passwordController.dispose();
    _loginFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }
}
