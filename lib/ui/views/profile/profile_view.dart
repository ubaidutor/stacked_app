import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import 'profile_viewmodel.dart';

int num = 0;

class ProfileView extends StatelessWidget {
  const ProfileView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder.nonReactive(
      viewModelBuilder: () => ProfileViewModel(),
      builder: (context, viewModel, child) {
        num++;
        debugPrint('ProfileView rebuild count: $num');
        return Scaffold(
          backgroundColor: Theme.of(context).colorScheme.surface,
          body: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Profile View: $num',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 20),
              TextField(
                decoration: const InputDecoration(labelText: "Enter name"),
                onChanged: viewModel.updateName,
              ),
              const SizedBox(height: 20),
              ViewModelBuilder.reactive(
                viewModelBuilder: () => viewModel,
                builder: (context, model, child) => Text(
                  model.name,
                  style: const TextStyle(fontSize: 20),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
