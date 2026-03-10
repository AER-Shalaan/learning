import 'package:json_annotation/json_annotation.dart';
import 'package:learning/features/home/domain/models/product_model.dart';
import 'subcategory.dart';
import 'category.dart';
import 'brand.dart';

part 'product_dto.g.dart';

@JsonSerializable()
class ProductDTO {
  @JsonKey(name: 'sold')
  int? sold;

  @JsonKey(name: 'images')
  List<String>? images;

  @JsonKey(name: 'subcategory')
  List<Subcategory>? subcategory;

  @JsonKey(name: 'ratingsQuantity')
  int? ratingsQuantity;

  @JsonKey(name: '_id')
  String? id;

  @JsonKey(name: 'title')
  String? title;

  @JsonKey(name: 'slug')
  String? slug;

  @JsonKey(name: 'description')
  String? description;

  @JsonKey(name: 'quantity')
  int? quantity;

  @JsonKey(name: 'price')
  num? price;

  @JsonKey(name: 'imageCover')
  String? imageCover;

  @JsonKey(name: 'category')
  Category? category;

  @JsonKey(name: 'brand')
  Brand? brand;

  @JsonKey(name: 'ratingsAverage')
  num? ratingsAverage;

  @JsonKey(name: 'createdAt')
  DateTime? createdAt;

  @JsonKey(name: 'updatedAt')
  DateTime? updatedAt;

  @JsonKey(name: 'id')
  String? productId;

  ProductDTO({
    this.sold,
    this.images,
    this.subcategory,
    this.ratingsQuantity,
    this.id,
    this.title,
    this.slug,
    this.description,
    this.quantity,
    this.price,
    this.imageCover,
    this.category,
    this.brand,
    this.ratingsAverage,
    this.createdAt,
    this.updatedAt,
    this.productId,
  });

  ProductModel toDomain() => ProductModel(
    id: id ?? '',
    title: title ?? '',
    description: description ?? '',
    price: price?.toDouble() ?? 0.0,
    imageUrl: imageCover ?? '',
  );

  factory ProductDTO.fromJson(Map<String, dynamic> json) =>
      _$ProductDTOFromJson(json);

  Map<String, dynamic> toJson() => _$ProductDTOToJson(this);
}
