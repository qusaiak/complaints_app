import 'package:flutter/material.dart';

double scrollPercentage(ScrollController scrollController) {
  double currentScrollPosition = scrollController.position.pixels;
  double maxScrollExtent = scrollController.position.maxScrollExtent;
  double scrollPercentage = currentScrollPosition / maxScrollExtent;
  return scrollPercentage;
}
