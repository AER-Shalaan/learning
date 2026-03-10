import 'package:json_annotation/json_annotation.dart';
import 'pagination_info.dart';
import 'product_dto.dart';

part 'product_response.g.dart';

@JsonSerializable()
class ProductResponse {
  @JsonKey(name: 'results')
  int? results;

  @JsonKey(name: 'metadata')
  PaginationInfo? paginationInfo;

  @JsonKey(name: 'data')
  List<ProductDTO>? data;

  ProductResponse({this.results, this.paginationInfo, this.data});

  factory ProductResponse.fromJson(Map<String, dynamic> json) =>
      _$ProductResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ProductResponseToJson(this);
}
