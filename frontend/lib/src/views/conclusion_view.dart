import 'package:flutter/material.dart';
import 'package:ouvidoria/src/routes/app_route.dart';
import 'package:ouvidoria/src/utils/colors_util.dart' show ColorsUtil;
import 'package:ouvidoria/src/utils/images_util.dart' show ImagesUtil;

class ConclusionView extends StatelessWidget {
  const ConclusionView({super.key});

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
              'Seu registro foi recebido. Anote o seu protocolo:',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w400,
                letterSpacing: -1.8,
                color: ColorsUtil.blackColor,
              ),
            ),
            Text(
              'PROTOCOLO123456789',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.4,
                color: ColorsUtil.blackColor,
              ),
            ),
            const SizedBox(height: 54),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FilledButton(
                  onPressed: () {
                    Navigator.pushNamedAndRemoveUntil(context, AppRoute.homeRoute, (route) => false);
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: ColorsUtil.greyColor,
                    fixedSize: const Size(290, 38),
                  ),
                  child: const Text(
                    'Fazer Novo Registro',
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
          ],
        ),
      ),
    );
  }
}
