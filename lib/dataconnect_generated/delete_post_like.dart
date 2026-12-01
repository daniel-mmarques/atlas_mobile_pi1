part of 'atlas.dart';

class DeletePostLikeVariablesBuilder {
  String postId;
  String userId;

  final FirebaseDataConnect _dataConnect;
  DeletePostLikeVariablesBuilder(this._dataConnect, {required  this.postId,required  this.userId,});
  Deserializer<DeletePostLikeData> dataDeserializer = (dynamic json)  => DeletePostLikeData.fromJson(jsonDecode(json));
  Serializer<DeletePostLikeVariables> varsSerializer = (DeletePostLikeVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<DeletePostLikeData, DeletePostLikeVariables>> execute() {
    return ref().execute();
  }

  MutationRef<DeletePostLikeData, DeletePostLikeVariables> ref() {
    DeletePostLikeVariables vars= DeletePostLikeVariables(postId: postId,userId: userId,);
    return _dataConnect.mutation("DeletePostLike", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class DeletePostLikePostLikeDelete {
  final String postId;
  final String userId;
  DeletePostLikePostLikeDelete.fromJson(dynamic json):
  
  postId = nativeFromJson<String>(json['postId']),
  userId = nativeFromJson<String>(json['userId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final DeletePostLikePostLikeDelete otherTyped = other as DeletePostLikePostLikeDelete;
    return postId == otherTyped.postId && 
    userId == otherTyped.userId;
    
  }
  @override
  int get hashCode => Object.hashAll([postId.hashCode, userId.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['postId'] = nativeToJson<String>(postId);
    json['userId'] = nativeToJson<String>(userId);
    return json;
  }

  DeletePostLikePostLikeDelete({
    required this.postId,
    required this.userId,
  });
}

@immutable
class DeletePostLikeData {
  final DeletePostLikePostLikeDelete? postLike_delete;
  DeletePostLikeData.fromJson(dynamic json):
  
  postLike_delete = json['postLike_delete'] == null ? null : DeletePostLikePostLikeDelete.fromJson(json['postLike_delete']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final DeletePostLikeData otherTyped = other as DeletePostLikeData;
    return postLike_delete == otherTyped.postLike_delete;
    
  }
  @override
  int get hashCode => postLike_delete.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (postLike_delete != null) {
      json['postLike_delete'] = postLike_delete!.toJson();
    }
    return json;
  }

  DeletePostLikeData({
    this.postLike_delete,
  });
}

@immutable
class DeletePostLikeVariables {
  final String postId;
  final String userId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  DeletePostLikeVariables.fromJson(Map<String, dynamic> json):
  
  postId = nativeFromJson<String>(json['postId']),
  userId = nativeFromJson<String>(json['userId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final DeletePostLikeVariables otherTyped = other as DeletePostLikeVariables;
    return postId == otherTyped.postId && 
    userId == otherTyped.userId;
    
  }
  @override
  int get hashCode => Object.hashAll([postId.hashCode, userId.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['postId'] = nativeToJson<String>(postId);
    json['userId'] = nativeToJson<String>(userId);
    return json;
  }

  DeletePostLikeVariables({
    required this.postId,
    required this.userId,
  });
}

