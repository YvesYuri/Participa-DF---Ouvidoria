import 'package:flutter/material.dart';
import 'package:ouvidoria/src/routes/app_route.dart' show AppRoute;
import 'package:ouvidoria/src/utils/colors_util.dart' show ColorsUtil;
import 'package:ouvidoria/src/utils/images_util.dart' show ImagesUtil;

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 22),
                  child: Image.asset(ImagesUtil.shapeHeader, height: 44)),
                const SizedBox(width: 28),
                Image.asset(ImagesUtil.logo),
                const SizedBox(width: 28),
                 Padding(
                  padding: const EdgeInsets.only(bottom: 22),
                  child: Image.asset(ImagesUtil.shapeHeader, height: 44)),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              'Olá, você está no canal da Ouvidoria do DF!',
              style: TextStyle(
                fontSize: 42,
                fontWeight: FontWeight.w400,
                letterSpacing: -1.8,
                color: ColorsUtil.blackColor,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'O que deseja fazer?',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w400,
                letterSpacing: -0.4,
                color: ColorsUtil.blackColor,
              ),
            ),
            const SizedBox(height: 42),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FilledButton(
                  onPressed: () {
                    Navigator.pushNamed(context, AppRoute.firstStepRoute);
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: ColorsUtil.greyColor,
                    fixedSize: const Size(290, 38),
                  ),
                  child: const Text(
                    'Novo Registro',
                    style: TextStyle(
                      color: ColorsUtil.whiteColor,
                      fontSize: 22,
                      fontWeight: FontWeight.w400,
                      letterSpacing: -1.4,
                    ),
                  ),
                ),
                const SizedBox(width: 28),
                FilledButton(
                  onPressed: () {},
                  style: FilledButton.styleFrom(
                    backgroundColor: ColorsUtil.greyColor,
                    fixedSize: const Size(290, 38),
                  ),
                  child: const Text(
                    'Consultar Registro',
                    style: TextStyle(
                      color: ColorsUtil.whiteColor,
                      fontSize: 22,
                      fontWeight: FontWeight.w400,
                      letterSpacing: -1.4,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 120),
            Text(
              'Se você não conseguir fazer o seu registro, ligue na Central 162.',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w500,
                letterSpacing: -1.2,
                color: ColorsUtil.blackColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
