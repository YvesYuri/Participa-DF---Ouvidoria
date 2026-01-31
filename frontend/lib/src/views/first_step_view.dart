import 'package:flutter/material.dart';
import 'package:ouvidoria/src/routes/app_route.dart';
import 'package:ouvidoria/src/utils/colors_util.dart';
import 'package:ouvidoria/src/utils/images_util.dart' show ImagesUtil;
import 'package:ouvidoria/src/view_models/new_register_view_model.dart';
import 'package:provider/provider.dart';

class FirstStepView extends StatelessWidget {
  FirstStepView({super.key});

  final ScrollController _attachScrollController = ScrollController();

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
                      'Etapa 1 de 4',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w400,
                        letterSpacing: -0.8,
                        color: ColorsUtil.blackColor,
                      ),
                    ),
                    Text(
                      'Novo Registro',
                      style: TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.w400,
                        letterSpacing: -0.8,
                        color: ColorsUtil.blackColor,
                      ),
                    ),
                    const SizedBox(height: 22),
                    Expanded(
                      child: Stack(
                        children: [
                          Container(
                            width: double.maxFinite,
                            height: double.maxFinite,
                            decoration: BoxDecoration(
                              color: ColorsUtil.whiteColor,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: ColorsUtil.greyColor.withAlpha(100),
                                width: 1.4,
                              ),
                            ),
                            padding: const EdgeInsets.all(2),
                            child: TextField(
                              controller: context
                                  .read<NewRegisterViewModel>()
                                  .descriptionController,
                              maxLines: null,
                              expands: true,
                              style: TextStyle(
                                fontSize: 24,
                                color: ColorsUtil.blackColor,
                                letterSpacing: -0.8,
                                height: 1.2,
                              ),
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.all(8),
                                filled: true,
                                fillColor: ColorsUtil.whiteColor,
                                hoverColor: ColorsUtil.whiteColor,
    
                                hintText:
                                    "Escreva aqui o seu registro. É importante que seu relato seja sobre um tema por vez e bem detalhado.",
                                hintStyle: TextStyle(
                                  fontSize: 24,
                                  color: ColorsUtil.greyColor,
                                  letterSpacing: -0.8,
                                  height: -1,
                                ),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                          Consumer<NewRegisterViewModel>(
                            builder:
                                (context, newRegisterViewModel, child) {
                                  if (newRegisterViewModel
                                      .showAttachmentOptions) {
                                    return Positioned(
                                      right: 16,
                                      bottom: 72,
                                      child: Container(
                                        width: 156,
                                        height: 162,
                                        decoration: BoxDecoration(
                                          color: ColorsUtil.nudeColor,
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        padding: const EdgeInsets.all(12),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment
                                                  .spaceBetween,
                                          children: [
                                            MouseRegion(
                                              cursor:
                                                  SystemMouseCursors.click,
                                              child: GestureDetector(
                                                onTap: () {
                                                  newRegisterViewModel
                                                      .pickAudioFile();
                                                },
                                                child: Row(
                                                  children: [
                                                    Image.asset(
                                                      ImagesUtil.micIcon,
                                                      height: 36,
                                                    ),
                                                    const SizedBox(
                                                      width: 8,
                                                    ),
                                                    Text(
                                                      'Incluir áudios',
                                                      style: TextStyle(
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        letterSpacing: -0.6,
                                                        color: ColorsUtil
                                                            .blackColor,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            MouseRegion(
                                              cursor:
                                                  SystemMouseCursors.click,
                                              child: GestureDetector(
                                                onTap: () {
                                                  newRegisterViewModel
                                                      .pickImageFile();
                                                },
                                                child: Row(
                                                  children: [
                                                    Image.asset(
                                                      ImagesUtil.imageIcon,
                                                      height: 36,
                                                    ),
                                                    const SizedBox(
                                                      width: 8,
                                                    ),
                                                    Text(
                                                      'Incluir fotos',
                                                      style: TextStyle(
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        letterSpacing: -0.6,
                                                        color: ColorsUtil
                                                            .blackColor,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            MouseRegion(
                                              cursor:
                                                  SystemMouseCursors.click,
                                              child: GestureDetector(
                                                onTap: () {
                                                  newRegisterViewModel
                                                      .pickVideoFile();
                                                },
                                                child: Row(
                                                  children: [
                                                    Image.asset(
                                                      ImagesUtil.playIcon,
                                                      height: 36,
                                                    ),
                                                    const SizedBox(
                                                      width: 8,
                                                    ),
                                                    Text(
                                                      'Incluir vídeos',
                                                      style: TextStyle(
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        letterSpacing: -0.6,
                                                        color: ColorsUtil
                                                            .blackColor,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  } else {
                                    return Container();
                                  }
                                },
                          ),
                          Consumer<NewRegisterViewModel>(
                            builder:
                                (context, newRegisterViewModel, child) {
                                  return Positioned(
                                    right: 14,
                                    bottom: 14,
                                    child: Tooltip(
                                      message:
                                          newRegisterViewModel
                                              .showAttachmentOptions
                                          ? 'Fechar opções de anexos'
                                          : 'Abrir opções de anexos',
                                      child: MouseRegion(
                                        cursor: SystemMouseCursors.click,
                                        child: GestureDetector(
                                          onTap: () {
                                            newRegisterViewModel
                                                .toggleAttachmentOptions();
                                          },
                                          child: Image.asset(
                                            newRegisterViewModel
                                                    .showAttachmentOptions
                                                ? ImagesUtil.closeIcon
                                                : ImagesUtil.addIcon,
                                            width: 56,
                                            height: 56,
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Consumer<NewRegisterViewModel>(
                      builder: (context, newRegisterViewModel, _) {
                        if (newRegisterViewModel.attachedFiles.isNotEmpty) {
                          return SizedBox(
                            height: 54,
                            child: Scrollbar(
                              thumbVisibility: true,
                              trackVisibility: true,
                              controller: _attachScrollController,
                              child: Padding(
                                padding: const EdgeInsets.only(bottom: 16),
                                child: ListView.builder(
                                  controller: _attachScrollController,
                                  itemCount: newRegisterViewModel
                                      .attachedFiles.length,
                                  shrinkWrap: true,
                                  physics: AlwaysScrollableScrollPhysics(),
                                  scrollDirection: Axis.horizontal,
                                  itemBuilder: (context, index) {
                                    var file = newRegisterViewModel
                                        .attachedFiles[index];
                                    return Container(
                                      margin: const EdgeInsets.only(
                                        right: 8,
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        color: ColorsUtil.nudeColor,
                                        borderRadius: BorderRadius.circular(
                                          4,
                                        ),
                                      ),
                                      child: Row(
                                        children: [
                                          Image.asset(
                                            file.type == 'audio'
                                                ? ImagesUtil.micIcon
                                                : file.type == 'image'
                                                ? ImagesUtil.imageIcon
                                                : ImagesUtil.playIcon,
                                            height: 28,
                                          ),
                                          const SizedBox(width: 6),
                                          Text(
                                            file.name,
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.w400,
                                              letterSpacing: -0.6,
                                              color: ColorsUtil.blackColor,
                                            ),
                                          ),
                                          const SizedBox(width: 12),
                                          Tooltip(
                                            message: 'Remover anexo',
                                            child: MouseRegion(
                                              cursor:
                                                  SystemMouseCursors.click,
                                              child: GestureDetector(
                                                onTap: () {
                                                  newRegisterViewModel
                                                      .removeAttachedFile(
                                                        file,
                                                      );
                                                },
                                                child: Icon(
                                                  Icons.close,
                                                  size: 22,
                                                  color: ColorsUtil
                                                      .blackColor
                                                      .withAlpha(150),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                          );
                        } else {
                          return Container();
                        }
                      },
                    ),
                    const SizedBox(height: 49),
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
                        FilledButton(
                          onPressed: () {
                            Navigator.pushNamed(context, AppRoute.secondStepRoute);
                          },
                          style: FilledButton.styleFrom(
                            backgroundColor: ColorsUtil.blueColor,
                            fixedSize: const Size(152, 38),
                          ),
                          child: const Text(
                            'Avançar  >',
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
