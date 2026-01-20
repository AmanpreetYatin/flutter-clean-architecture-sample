import 'package:demo_application/exports.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeBloc(getIt<HomeRepository>()),
      child: const HomeView(),
    );
  }
}

