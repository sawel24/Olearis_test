import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:olearis_test/features/items/presentation/bloc/items_event.dart';
import 'package:olearis_test/features/items/presentation/bloc/items_state.dart';

class ItemsBloc extends Bloc<ItemsEvent, ItemsState> {
  ItemsBloc() : super(ItemsInitial()) {
    on<LoadItems>((event, emit) {
      emit(ItemsLoaded([]));
    });

    on<AddItem>((event, emit) {
      if (state is ItemsLoaded) {
        final currentItems = (state as ItemsLoaded).items;
        final newItems = [...currentItems, 'Item ${currentItems.length}'];
        emit(ItemsLoaded(newItems));
      }
    });

    on<DeleteLastItem>((event, emit) {
      if (state is ItemsLoaded) {
        final currentItems = (state as ItemsLoaded).items;
        if (currentItems.isNotEmpty) {
          final newItems = [...currentItems]..removeLast();
          emit(ItemsLoaded(newItems));
        }
      }
    });
  }
}
