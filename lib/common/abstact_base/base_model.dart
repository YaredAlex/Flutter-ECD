abstract class BaseModel<T> {
  Map<String, dynamic> toJson();
  String get docName;
}
