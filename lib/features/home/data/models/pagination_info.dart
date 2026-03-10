import 'package:json_annotation/json_annotation.dart';

part 'pagination_info.g.dart';

@JsonSerializable()
class PaginationInfo {
  @JsonKey(name: 'currentPage')
  int? currentPage;

  @JsonKey(name: 'numberOfPages')
  int? numberOfPages;

  @JsonKey(name: 'limit')
  int? limit;

  @JsonKey(name: 'nextPage')
  int? nextPage;

  PaginationInfo({
    this.currentPage,
    this.numberOfPages,
    this.limit,
    this.nextPage,
  });

  factory PaginationInfo.fromJson(Map<String, dynamic> json) =>
      _$PaginationInfoFromJson(json);

  Map<String, dynamic> toJson() => _$PaginationInfoToJson(this);
}
