import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../cubit/form_options_cubit.dart';

class FormOptionsHost extends StatelessWidget {
  const FormOptionsHost({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final String lang = Localizations.localeOf(context).languageCode;
    return BlocProvider(
      create: (_) => FormOptionsCubit(sl(), lang: lang)..load(),
      child: child,
    );
  }
}
