import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:olearis_test/core/constants/ui_constants.dart';
import 'package:olearis_test/features/items/presentation/bloc/items_bloc.dart';
import 'package:olearis_test/features/items/presentation/bloc/items_event.dart';
import 'package:olearis_test/features/items/presentation/bloc/items_state.dart';
import 'package:olearis_test/gen/assets.gen.dart';

class ItemsPage extends StatelessWidget {
  const ItemsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (_) => ItemsBloc()..add(LoadItems()), child: const ItemsView());
  }
}

class ItemsView extends StatelessWidget {
  const ItemsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ItemsBloc, ItemsState>(
      builder: (context, state) {
        final hasItems = state is ItemsLoaded && state.items.isNotEmpty;
        return Scaffold(
          appBar: AppBar(
            title: const Text('Markup Test'),
            actions: [
              IconButton(
                icon: const Icon(Icons.remove,color: Colors.white,),
                onPressed: hasItems ? () => context.read<ItemsBloc>().add(DeleteLastItem()) : null,
              ),
              IconButton(icon: const Icon(Icons.add), onPressed: () => context.read<ItemsBloc>().add(AddItem())),
            ],
          ),
          body: SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              physics: ClampingScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: MediaQuery.sizeOf(context).height - kToolbarHeight - MediaQuery.paddingOf(context).top,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox.shrink(),
                    Padding(
                      padding: const EdgeInsets.all(UiConstants.largePadding),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(UiConstants.largeBorderRadius),
                          border: Border.all(color: Colors.black),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(UiConstants.smallPadding),
                          child: Assets.images.olearisLogo.image(height: 70),
                        ),
                      ),
                    ),
                    if (state is ItemsLoaded)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: UiConstants.mediumPadding),
                        child: GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                            childAspectRatio: 4,
                          ),
                          itemCount: state.items.length,
                          itemBuilder: (context, index) {
                            return Container(
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.black, width: 2),
                                borderRadius: BorderRadius.circular(UiConstants.smallBorderRadius),
                                color: Colors.white,
                              ),
                              child: Center(
                                child: Text(state.items[index], style: Theme.of(context).textTheme.bodyLarge),
                              ),
                            );
                          },
                        ),
                      )
                    else
                      SizedBox.shrink(),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
