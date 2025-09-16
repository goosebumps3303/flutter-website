import 'package:go_router/go_router.dart';
import 'package:my_flutter_website/features/about/presentation/about_page.dart';
import 'package:my_flutter_website/features/blog/presentation/blog_page.dart';
import 'package:my_flutter_website/features/home/presentation/home_page.dart';
import 'package:my_flutter_website/features/course/presentation/courses_page.dart';

class Routes {
  static const String home = '/';
  static const String courses = '/courses';
  static const String blog = '/blog';
  static const String about = '/about';
}

class AppRoute {
  static final router = GoRouter(
    routes: [
      GoRoute(
        path: Routes.home,
        pageBuilder: (context, state) => const NoTransitionPage(child: HomePage()),
      ),
      GoRoute(
        path: Routes.courses,
        pageBuilder: (context, state) => const NoTransitionPage(child: CoursesPage()),
      ),
      GoRoute(
        path: Routes.blog,
        pageBuilder: (context, state) => const NoTransitionPage(child: BlogPage()),
      ),
      GoRoute(
        path: Routes.about,
        pageBuilder: (context, state) => const NoTransitionPage(child: AboutPage()),
      ),
    ],
  );
}
