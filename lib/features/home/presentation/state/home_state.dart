import 'package:grocio/core/enums/view_state.dart';
import 'package:grocio/features/home/data/models/home_header_model.dart';

import '../../data/models/banner_model.dart';
import '../../data/models/category_model.dart';
import '../../data/models/section_model.dart';

class HomeState {
  final ViewState state;

  final List<BannerModel> banners;

  final List<CategoryModel> categories;

  final List<SectionModel> sections;

  final String? errorMessage;
  final HomeHeaderModel? header;

 const HomeState({
  this.state = ViewState.idle,
  this.header,
  this.banners = const [],
  this.categories = const [],
  this.sections = const [],
  this.errorMessage,
});

  HomeState copyWith({
    ViewState? state,
    HomeHeaderModel? header,
    List<BannerModel>? banners,
    List<CategoryModel>? categories,
    List<SectionModel>? sections,
    String? errorMessage,
  }) {
    return HomeState(
      state: state ?? this.state,
      header: header ?? this.header,
      banners: banners ?? this.banners,
      categories: categories ?? this.categories,
      sections: sections ?? this.sections,
      errorMessage: errorMessage,
    );
  }
}