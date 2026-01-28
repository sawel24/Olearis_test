abstract class ItemsState {}

class ItemsInitial extends ItemsState {}

class ItemsLoaded extends ItemsState {
  final List<String> items;

  ItemsLoaded(this.items);
}