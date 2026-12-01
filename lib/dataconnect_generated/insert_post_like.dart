part of 'atlas.dart';

class InsertPostLikeVariablesBuilder {
  String postId;
  String userId;

  final FirebaseDataConnect _dataConnect;
  InsertPostLikeVariablesBuilder(this._dataConnect, {required  this.postId,required  this.userId,});
  Deserializer<InsertPostLikeData> dataDeserializer = (dynamic json)  => InsertPostLikeData.fromJson(jsonDecode(json));
  Serializer<InsertPostLikeVariables> varsSerializer = (InsertPostLikeVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<InsertPostLikeData, InsertPostLikeVariables>> execute() {
    return ref().execute();
  }

  MutationRef<InsertPostLikeData, InsertPostLikeVariables> ref() {
    InsertPostLikeVariables vars= InsertPostLikeVariables(postId: postId,userId: userId,);
    return _dataConnect.mutation("InsertPostLike", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class InsertPostLikePostLikeUpsert {
  final String postId;
  final String userId;
  InsertPostLikePostLikeUpsert.fromJson(dynamic json):
  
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

    final InsertPostLikePostLikeUpsert otherTyped = other as InsertPostLikePostLikeUpsert;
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

  InsertPostLikePostLikeUpsert({
    required this.postId,
    required this.userId,
  });
}

@immutable
class InsertPostLikeData {
  final InsertPostLikePostLikeUpsert postLike_upsert;
  InsertPostLikeData.fromJson(dynamic json):
  
  postLike_upsert = InsertPostLikePostLikeUpsert.fromJson(json['postLike_upsert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final InsertPostLikeData otherTyped = other as InsertPostLikeData;
    return postLike_upsert == otherTyped.postLike_upsert;
    
  }
  @override
  int get hashCode => postLike_upsert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['postLike_upsert'] = postLike_upsert.toJson();
    return json;
  }

  InsertPostLikeData({
    required this.postLike_upsert,
  });
}

@immutable
class InsertPostLikeVariables {
  final String postId;
  final String userId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  InsertPostLikeVariables.fromJson(Map<String, dynamic> json):
  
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

    final InsertPostLikeVariables otherTyped = other as InsertPostLikeVariables;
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

  InsertPostLikeVariables({
    required this.postId,
    required this.userId,
  });
}

