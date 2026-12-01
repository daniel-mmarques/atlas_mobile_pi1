part of 'atlas.dart';

class AddPostCommentVariablesBuilder {
  String postId;
  String userId;
  String text;

  final FirebaseDataConnect _dataConnect;
  AddPostCommentVariablesBuilder(this._dataConnect, {required  this.postId,required  this.userId,required  this.text,});
  Deserializer<AddPostCommentData> dataDeserializer = (dynamic json)  => AddPostCommentData.fromJson(jsonDecode(json));
  Serializer<AddPostCommentVariables> varsSerializer = (AddPostCommentVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<AddPostCommentData, AddPostCommentVariables>> execute() {
    return ref().execute();
  }

  MutationRef<AddPostCommentData, AddPostCommentVariables> ref() {
    AddPostCommentVariables vars= AddPostCommentVariables(postId: postId,userId: userId,text: text,);
    return _dataConnect.mutation("AddPostComment", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class AddPostCommentPostCommentInsert {
  final String id;
  AddPostCommentPostCommentInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AddPostCommentPostCommentInsert otherTyped = other as AddPostCommentPostCommentInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  AddPostCommentPostCommentInsert({
    required this.id,
  });
}

@immutable
class AddPostCommentData {
  final AddPostCommentPostCommentInsert postComment_insert;
  AddPostCommentData.fromJson(dynamic json):
  
  postComment_insert = AddPostCommentPostCommentInsert.fromJson(json['postComment_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AddPostCommentData otherTyped = other as AddPostCommentData;
    return postComment_insert == otherTyped.postComment_insert;
    
  }
  @override
  int get hashCode => postComment_insert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['postComment_insert'] = postComment_insert.toJson();
    return json;
  }

  AddPostCommentData({
    required this.postComment_insert,
  });
}

@immutable
class AddPostCommentVariables {
  final String postId;
  final String userId;
  final String text;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  AddPostCommentVariables.fromJson(Map<String, dynamic> json):
  
  postId = nativeFromJson<String>(json['postId']),
  userId = nativeFromJson<String>(json['userId']),
  text = nativeFromJson<String>(json['text']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final AddPostCommentVariables otherTyped = other as AddPostCommentVariables;
    return postId == otherTyped.postId && 
    userId == otherTyped.userId && 
    text == otherTyped.text;
    
  }
  @override
  int get hashCode => Object.hashAll([postId.hashCode, userId.hashCode, text.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['postId'] = nativeToJson<String>(postId);
    json['userId'] = nativeToJson<String>(userId);
    json['text'] = nativeToJson<String>(text);
    return json;
  }

  AddPostCommentVariables({
    required this.postId,
    required this.userId,
    required this.text,
  });
}

