import 'package:flutter/material.dart';
import 'package:ouvidoria/src/routes/app_route.dart';
import 'package:ouvidoria/src/utils/colors_util.dart';
import 'package:ouvidoria/src/utils/images_util.dart' show ImagesUtil;
import 'package:ouvidoria/src/utils/subject_util.dart' show SubjectUtil;
import 'package:ouvidoria/src/view_models/new_register_view_model.dart';
import 'package:provider/provider.dart';

class SecondStepView extends StatelessWidget {
  const SecondStepView({super.key});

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
                      'Etapa 2 de 4',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w400,
                        letterSpacing: -0.8,
                        color: ColorsUtil.blackColor,
                      ),
                    ),
                    Text(
                      'Novo Registro - Assunto',
                      style: TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.w400,
                        letterSpacing: -0.8,
                        color: ColorsUtil.blackColor,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Consumer<NewRegisterViewModel>(
                      builder: (context, newRegisterViewModel, _) {
                        return Autocomplete<String>(
                          textEditingController: newRegisterViewModel.subjectController,
                          focusNode: newRegisterViewModel.subjectFocusNode,
                          fieldViewBuilder:
                              (
                                context,
                                textEditingController,
                                focusNode,
                                onFieldSubmitted,
                              ) => TextField(
                                controller: textEditingController,
                                focusNode: focusNode,
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w400,
                                  letterSpacing: -1.0,
                                  color: ColorsUtil.blackColor,
                                ),
                                decoration: InputDecoration(
                                  hintText:
                                      'Pesquise o assunto do seu registro',
                                  hintStyle: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w400,
                                    letterSpacing: -1.0,
                                    color: ColorsUtil.greyColor,
                                  ),
                                  suffixIcon: MouseRegion(
                                    cursor: SystemMouseCursors.click,
                                    child: GestureDetector(
                                      onTap: () {},
                                      child: const Icon(
                                        Icons.arrow_drop_down,
                                        size: 36,
                                      ),
                                    ),
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(4),
                                    borderSide: BorderSide(
                                      color: ColorsUtil.greyColor.withAlpha(100),
                                      width: 1.4,
                                    ),
                                  ),
                                ),
                              ),
                          optionsBuilder: (textEditingValue) =>
                              SubjectUtil.subjects.where(
                                (option) => option.toLowerCase().contains(
                                  textEditingValue.text.toLowerCase(),
                                ),
                              ),
                          optionsViewBuilder: (context, onSelected, options) =>
                              Material(
                                elevation: 4,
                                color: ColorsUtil.whiteColor,
                                child: ListView(
                                  padding: EdgeInsets.zero,
                                  shrinkWrap: true,
                                  children: options
                                      .map(
                                        (option) => ListTile(
                                          title: Text(
                                            option,
                                            style: TextStyle(
                                              fontSize: 22,
                                              fontWeight: FontWeight.w400,
                                              letterSpacing: -1.0,
                                              color: ColorsUtil.blackColor,
                                            ),
                                          ),
                                          onTap: () {
                                            onSelected(option);
                                          },
                                        ),
                                      )
                                      .toList(),
                                ),
                              ),
                        );
                      }
                    ),
                    Expanded(child: Container()),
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
                            Navigator.pushNamed(context, AppRoute.thirdStepRoute);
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
