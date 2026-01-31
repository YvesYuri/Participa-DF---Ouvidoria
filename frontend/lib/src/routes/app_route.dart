import 'package:flutter/material.dart' show BuildContext, WidgetBuilder;
import 'package:ouvidoria/src/views/conclusion_view.dart' show ConclusionView;
import 'package:ouvidoria/src/views/first_step_view.dart' show FirstStepView;
import 'package:ouvidoria/src/views/fourth_step_view.dart' show FourthStepView;
import 'package:ouvidoria/src/views/home_view.dart' show HomeView;
import 'package:ouvidoria/src/views/second_step_view.dart' show SecondStepView;
import 'package:ouvidoria/src/views/summary_view.dart' show SummaryView;
import 'package:ouvidoria/src/views/third_step_view.dart' show ThirdStepView;

class AppRoute {
  static const String initialRoute = homeRoute;

  static const String homeRoute = '/home';
  static const String firstStepRoute = '/first-step';
  static const String secondStepRoute = '/second-step';
  static const String thirdStepRoute = '/third-step';
  static const String fourthStepRoute = '/fourth-step';
  static const String summaryRoute = '/summary';
  static const String conclusionRoute = '/conclusion';

  static Map<String, WidgetBuilder> routes(BuildContext context) {
    return {
      homeRoute: (context) => const HomeView(),
      firstStepRoute: (context) => FirstStepView(),
      secondStepRoute: (context) => SecondStepView(),
      thirdStepRoute: (context) => ThirdStepView(),
      fourthStepRoute: (context) => FourthStepView(),
      summaryRoute: (context) => const SummaryView(),
      conclusionRoute: (context) => const ConclusionView(),
    };
  }
}