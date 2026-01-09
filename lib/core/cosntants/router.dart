
import 'package:go_router/go_router.dart';
import 'package:ulearning_app/core/cosntants/app_routes.dart';
import 'package:ulearning_app/view/screens/login_page.dart';
import 'package:ulearning_app/view/screens/sign_up.dart';
import 'package:ulearning_app/view/screens/welcome.dart';
GoRouter router=GoRouter(routes: [



GoRoute(
  
  path: "/",
name: AppRoutes.welcomePage,
pageBuilder: (context,state)=>NoTransitionPage(child: WelcomePage())

),


GoRoute(
  
  path: "/loginPage",
name: AppRoutes.logInPage,
pageBuilder: (context,state)=>NoTransitionPage(child: LoginPage())

),

GoRoute(
  
  path: "/signPage",
name: AppRoutes.signPage,
pageBuilder: (context,state)=>NoTransitionPage(child: SignUpPage())

)


]

);