part of 'category_list_bloc.dart';

abstract class CategoryListState {}

final class CategoryListInitial extends CategoryListState {}
final class CategoryListLoading extends CategoryListState {}
final class CategoryListLoaded extends CategoryListState {
  final CategoryListModel categoryListModel;
  CategoryListLoaded(this.categoryListModel);
}
final class CategoryListError extends CategoryListState {
  final String message;
  CategoryListError(this.message);
}

