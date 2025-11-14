// ValueNotifiers : Hold the data
// ValueListenebleBuilder : Listen the data changes and rebuild the widgets (dont need satstate)
import 'package:flutter/material.dart';

ValueNotifier <int> selectedPageNotifier = ValueNotifier(0);
ValueNotifier <bool> isDarkModeNotifier = ValueNotifier(false);
