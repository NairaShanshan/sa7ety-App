

import 'package:go_router/go_router.dart';
import 'package:se7ety/features/auth/presentation/pages/login_screen.dart';
import 'package:se7ety/features/onboarding/onboarding_screen.dart';
import 'package:se7ety/features/welcome/welcome_screen.dart';

import '../../features/splash/splash_screen.dart';

class Routes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String welcome = '/welcome';
  static const String login = '/login';
  static const String register = '/register';
  static const String main = '/main';
  static const String forgetSendEmail = '/forget-send-email';
  static const String detailsScreen = '/detailsScreen';
  static const String placeOrder = '/placeOrder';
  static const String submitOrder = '/submitOrder';

  static final routes = GoRouter(
    initialLocation: splash,
    routes: [
      GoRoute(path: splash, builder: (context, state) => const SplashScreen()),
      GoRoute(path: onboarding, builder: (context, state) => const OnboardingScreen()),
      GoRoute(path: welcome, builder: (context, state) => const WelcomeScreen()),
      GoRoute(path: login, builder: (context, state) => const LoginScreen()),
      // GoRoute(
      //   path: welcome,
      //   builder: (context, state) => const WelcomeScreen(),
      // ),
      // GoRoute(
      //   path: login,
      //   builder: (context, state) => BlocProvider(
      //     create: (context) => AuthCubit(),
      //     child: LoginScreen(),
      //   ),
      // ),
      // GoRoute(
      //   path: register,
      //   builder: (context, state) => BlocProvider(
      //     create: (context) => AuthCubit(),
      //     child: RegisterScreen(),
      //   ),
      // ),
      // GoRoute(
      //   path: main,
      //   builder: (context, state) => MainAppScreen(initialIndex: state.extra as int?,),
      // ),
      // GoRoute(
      //     path: detailsScreen,
      //     builder: (context, state) => BlocProvider(
      //         create: (context) => HomeCubit(),
      //         child: DetailsScreen(
      //           product: state.extra as Product,
      //         ))),
      // GoRoute(
      //     path: placeOrder,
      //     builder: (context, state) => BlocProvider(
      //         create: (context) => CartCubit(),
      //         child: PlaceOrderScreen(
      //           total: state.extra as String,
      //         ))),
      // GoRoute(
      //     path: submitOrder,
      //     builder: (context, state) => BlocProvider(
      //       create: (context)=> CartCubit(),
      //       child: SubmitOrder(
      //
      //       ),
      //     )),

      // GoRoute(
      //    path: forgetSendEmail,
      //    builder: (context, state) => BlocProvider(
      //       create: (context) => AuthCubit(),
      //       child: ForgetPasswordScreen(email: state.extra as String),
      //    ),
      // ),
    ],
  );
}
