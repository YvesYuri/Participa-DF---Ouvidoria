import 'package:flutter/material.dart';
import 'package:ouvidoria/src/routes/app_route.dart' show AppRoute;
import 'package:ouvidoria/src/services/file_picker_service.dart';
import 'package:ouvidoria/src/services/register_service.dart' show RegisterService;
import 'package:ouvidoria/src/utils/colors_util.dart';
import 'package:ouvidoria/src/utils/fonts_util.dart' show FontsUtil;
import 'package:ouvidoria/src/view_models/new_register_view_model.dart';
import 'package:provider/provider.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<FilePickerService>(create: (ctx) => FilePickerService()),
        Provider<RegisterService>(create: (ctx) => RegisterService()),
        ChangeNotifierProvider<NewRegisterViewModel>(
          create: (ctx) => NewRegisterViewModel(ctx.read<FilePickerService>(), ctx.read<RegisterService>()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Participa DF - Ouvidoria',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: ColorsUtil.greyColor),
          fontFamily: FontsUtil.tahoma,
          scaffoldBackgroundColor: ColorsUtil.whiteColor,
        ),
        themeMode: ThemeMode.light,
        routes: AppRoute.routes(context),
        initialRoute: AppRoute.initialRoute,
      ),
    );
  }
}
