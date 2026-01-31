import 'package:flutter/material.dart';
import 'package:ouvidoria/src/routes/app_route.dart' show AppRoute;
import 'package:ouvidoria/src/utils/colors_util.dart';
import 'package:ouvidoria/src/utils/images_util.dart' show ImagesUtil;

class FourthStepView extends StatelessWidget {
  const FourthStepView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(left: 86, right: 136),
          child: Row(
            children: [
              Column(
                children: [
                  Image.asset(ImagesUtil.shapeSideTop, height: 36),
                  Image.asset(ImagesUtil.logo, height: 76),
                  const SizedBox(height: 18),
                  Image.asset(ImagesUtil.shapeSideBottom, height: 172),
                ],
              ),
              const SizedBox(width: 24),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 42),
                    Text(
                      'Etapa 4 de 4',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w400,
                        letterSpacing: -0.8,
                        color: ColorsUtil.blackColor,
                      ),
                    ),
                    Text(
                      'Novo Registro - Identificação',
                      style: TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.w400,
                        letterSpacing: -0.8,
                        color: ColorsUtil.blackColor,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Esse registro pode ser feito de forma anônima.',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        letterSpacing: -1.2,
                        color: ColorsUtil.blackColor,
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          'Porém ao escolher o ',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            letterSpacing: -1.2,
                            color: ColorsUtil.blackColor,
                          ),
                        ),
                        Text(
                          'anonimato ',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -1.2,
                            color: ColorsUtil.blackColor,
                          ),
                        ),
                        Text(
                          'você ',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            letterSpacing: -1.2,
                            color: ColorsUtil.blackColor,
                          ),
                        ),
                        Text(
                          'NÃO PODERÁ ACOMPANHAR ',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -1.2,
                            color: ColorsUtil.blackColor,
                          ),
                        ),
                        Text(
                          'o andamento da sua manifestação.',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            letterSpacing: -1.2,
                            color: ColorsUtil.blackColor,
                          ),
                        ),
                      ],
                    ),
                    Expanded(child: Container(
                      height: double.maxFinite,
                      width: double.maxFinite,
                      alignment: Alignment.center,
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          MouseRegion(
                            cursor: SystemMouseCursors.click,
                            child: GestureDetector(
                              onTap: () {
                                Navigator.of(context).pushNamed(AppRoute.summaryRoute);
                              },
                              child: Row(
                                children: [
                                  Image.asset(
                                    ImagesUtil.anonymousIcon,
                                    height: 38,
                                  ),
                                  const SizedBox(width: 12),
                                  Text(
                                    'Não quero me identificar',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w400,
                                      letterSpacing: -0.8,
                                      color: ColorsUtil.blackColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 48),
                          Row(
                            children: [
                              Image.asset(
                                ImagesUtil.userIcon,
                                height: 34,
                              ),
                              const SizedBox(width: 12),
                              Text(
                                'Quero me identificar',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w400,
                                  letterSpacing: -0.8,
                                  color: ColorsUtil.blackColor,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    )),
                    const SizedBox(height: 36),
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        FilledButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          style: FilledButton.styleFrom(
                            backgroundColor: ColorsUtil.blueColor,
                            fixedSize: const Size(152, 38),
                          ),
                          child: const Text(
                            '<  Voltar',
                            style: TextStyle(
                              color: ColorsUtil.whiteColor,
                              fontSize: 22,
                              fontWeight: FontWeight.w400,
                              letterSpacing: -1.4,
                            ),
                          ),
                        ),
                        Text(
                          'Se você não conseguir fazer o seu registro, ligue na Central 162.',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            letterSpacing: -1.2,
                            color: ColorsUtil.blackColor,
                          ),
                        ),
                        SizedBox(
                          width: 152,
                          height: 38,
                        ),
                      ],
                    ),
                    const SizedBox(height: 60),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
