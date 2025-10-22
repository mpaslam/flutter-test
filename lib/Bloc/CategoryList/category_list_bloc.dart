import 'package:bloc/bloc.dart';
import 'package:flutter/widgets.dart';
import 'package:machinetestt/Repositary/Api/CategoryList/category_list_api.dart';
import 'package:machinetestt/Repositary/Model/category_list_model.dart';
part 'category_list_event.dart';
part 'category_list_state.dart';

class CategoryListBloc extends Bloc<CategoryListEvent, CategoryListState> {
  late CategoryListModel categoryListModel;
  CategoryListApi categoryListApi = CategoryListApi();

  CategoryListBloc() : super(CategoryListInitial()) {
    on<FetchCategoryListEvent>((event, emit) async {
      emit(CategoryListLoading());
      try {
        categoryListModel = await categoryListApi.get();
        emit(CategoryListLoaded(categoryListModel));
      } catch (e) {
        debugPrint("erorrrrrr category list $e");
        emit(CategoryListError(e.toString()));
      }
    });
  }
}
