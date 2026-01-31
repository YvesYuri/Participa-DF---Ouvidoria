import 'package:flutter/material.dart';
import 'package:ouvidoria/src/routes/app_route.dart' show AppRoute;
import 'package:ouvidoria/src/utils/colors_util.dart' show ColorsUtil;
import 'package:ouvidoria/src/utils/images_util.dart' show ImagesUtil;
import 'package:ouvidoria/src/view_models/new_register_view_model.dart' show NewRegisterViewModel;
import 'package:provider/provider.dart' show Consumer;

class SummaryView extends StatelessWidget {
  const SummaryView({super.key});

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
                      'Confirmação',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w400,
                        letterSpacing: -0.8,
                        color: ColorsUtil.blackColor,
                      ),
                    ),
                    Text(
                      'Novo Registro - Resumo',
                      style: TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.w400,
                        letterSpacing: -0.8,
                        color: ColorsUtil.blackColor,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Expanded(
                      child: Container(
                        height: double.maxFinite,
                        width: double.maxFinite,
                        alignment: Alignment.topLeft,
                        child: Consumer<NewRegisterViewModel>(
                          builder: (context, newRegisterViewModel, _) {
                            return ListView(
                              // mainAxisSize: MainAxisSize.min,
                              // mainAxisAlignment: MainAxisAlignment.start,
                              // crossAxisAlignment: CrossAxisAlignment.start,
                              shrinkWrap: true,
                              physics: const ClampingScrollPhysics(),
                              scrollDirection: Axis.vertical,
                              children: [
                                Text(
                                  'Registro',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: -1.2,
                                    color: ColorsUtil.blackColor,
                                  ),
                                ),
                                Text(
                                  newRegisterViewModel
                                      .descriptionController.text,
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: -1.2,
                                    color: ColorsUtil.blackColor,
                                  ),
                                ),
                                const SizedBox(height: 24),
                                Text(
                                  'Anexos',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: -1.2,
                                    color: ColorsUtil.blackColor,
                                  ),
                                ),
                                ListView.builder(
                                  shrinkWrap: true,
                                  physics: const ClampingScrollPhysics(),
                                  itemCount: newRegisterViewModel.attachedFiles.length,
                                  itemBuilder: (context, index) {
                                    final file = newRegisterViewModel.attachedFiles[index];
                                    return Text(
                                      file.name,
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w400,
                                        letterSpacing: -1.2,
                                        color: ColorsUtil.blackColor,
                                      ),
                                    );
                                  },
                                ),
                                const SizedBox(height: 24),
                                Text(
                                  'Assunto',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: -1.2,
                                    color: ColorsUtil.blackColor,
                                  ),
                                ),
                                Text(
                                  newRegisterViewModel
                                      .subjectController.text,
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: -1.2,
                                    color: ColorsUtil.blackColor,
                                  ),
                                ),
                                const SizedBox(height: 24),
                                Text(
                                  'Local',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: -1.2,
                                    color: ColorsUtil.blackColor,
                                  ),
                                ),
                                Text(
                                  newRegisterViewModel
                                      .searchController.text,
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: -1.2,
                                    color: ColorsUtil.blackColor,
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ),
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
                        Consumer<NewRegisterViewModel>(
                          builder: (context, newRegisterViewModel, _) {
                            return FilledButton(
                              onPressed: () async {
                                await newRegisterViewModel.createRegister().then((_) {
                                  Navigator.pushNamed(context, AppRoute.conclusionRoute);
                                });
                                
                              },
                              style: FilledButton.styleFrom(
                                backgroundColor: ColorsUtil.blueColor,
                                fixedSize: const Size(152, 38),
                              ),
                              child: const Text(
                                'Enviar  >',
                                style: TextStyle(
                                  color: ColorsUtil.whiteColor,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w400,
                                  letterSpacing: -1.4,
                                ),
                              ),
                            );
                          }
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
