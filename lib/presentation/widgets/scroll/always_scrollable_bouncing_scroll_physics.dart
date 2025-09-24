import 'package:flutter/material.dart';

class AlwaysScrollableBouncingScrollPhysics extends ScrollPhysics {
  const AlwaysScrollableBouncingScrollPhysics()
    : super(parent: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()));
}
