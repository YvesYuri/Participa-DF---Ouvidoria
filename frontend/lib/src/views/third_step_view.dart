import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart'
    show FlutterMap, MapOptions, TileLayer, Marker, MarkerLayer;
import 'package:ouvidoria/src/routes/app_route.dart' show AppRoute;
import 'package:ouvidoria/src/utils/colors_util.dart';
import 'package:ouvidoria/src/utils/images_util.dart' show ImagesUtil;
import 'package:ouvidoria/src/view_models/new_register_view_model.dart';
import 'package:provider/provider.dart';

class ThirdStepView extends StatelessWidget {
  const ThirdStepView({super.key});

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
                      'Etapa 3 de 4',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w400,
                        letterSpacing: -0.8,
                        color: ColorsUtil.blackColor,
                      ),
                    ),
                    Text(
                      'Novo Registro - Local do Registro',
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
                        return Expanded(
                          child: Stack(
                            children: [
                              FlutterMap(
                                mapController:
                                    newRegisterViewModel.mapController,
                                options: MapOptions(
                                  initialCenter:
                                      newRegisterViewModel.currentCenter,
                                  initialZoom: 13.0,
                                ),
                                children: [
                                  TileLayer(
                                    urlTemplate:
                                        'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                                    userAgentPackageName: 'com.exemplo.app',
                                  ),
                                  MarkerLayer(
                                    markers: [
                                      Marker(
                                        point: newRegisterViewModel
                                            .currentCenter,
                                        width: 80,
                                        height: 80,
                                        child: const Icon(
                                          Icons.location_on,
                                          color: Colors.red,
                                          size: 40,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              Positioned(
                                top: 10,
                                left: 10,
                                right: 10,
                                child: Column(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(
                                          8,
                                        ),
                                        boxShadow: const [
                                          BoxShadow(
                                            color: Colors.black26,
                                            blurRadius: 5,
                                          ),
                                        ],
                                      ),
                                      child: TextField(
                                        controller: newRegisterViewModel
                                            .searchController,
                                        style: TextStyle(
                                          fontSize: 22,
                                          color: ColorsUtil.blackColor,
                                          letterSpacing: -0.8,
                                        ),
                                        decoration: InputDecoration(
                                          contentPadding:
                                              const EdgeInsets.only(top: 8),
                                          hintText:
                                              "Pesquise o CEP, Cidade ou endereço",
                                          hintStyle: TextStyle(
                                            fontSize: 22,
                                            color: ColorsUtil.greyColor,
                                            letterSpacing: -0.8,
                                            height: -1,
                                          ),
                                          border: InputBorder.none,
                                          suffixIcon: IconButton(
                                            icon: const Icon(Icons.search),
                                            onPressed: () =>
                                                newRegisterViewModel
                                                    .searchPlaces(
                                                      newRegisterViewModel
                                                          .searchController
                                                          .text,
                                                    ),
                                          ),
                                        ),
                                        onSubmitted: newRegisterViewModel
                                            .searchPlaces,
                                      ),
                                    ),
                                    if (newRegisterViewModel
                                        .searchResults
                                        .isNotEmpty)
                                      Container(
                                        margin: const EdgeInsets.only(
                                          top: 5,
                                        ),
                                        color: Colors.white,
                                        child: ListView.builder(
                                          shrinkWrap: true,
                                          itemCount: newRegisterViewModel
                                              .searchResults
                                              .length,
                                          itemBuilder: (context, index) {
                                            final place =
                                                newRegisterViewModel
                                                    .searchResults[index];
                                            return ListTile(
                                              title: Text(
                                                place['display_name'],
                                              ),
                                              onTap: () {
                                                double lat = double.parse(
                                                  place['lat'],
                                                );
                                                double lon = double.parse(
                                                  place['lon'],
                                                );
                                                newRegisterViewModel
                                                    .moveToLocation(
                                                      lat,
                                                      lon,
                                                      place['display_name'],
                                                    );
                                              },
                                            );
                                          },
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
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
                        FilledButton(
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              AppRoute.fourthStepRoute,
                            );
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
