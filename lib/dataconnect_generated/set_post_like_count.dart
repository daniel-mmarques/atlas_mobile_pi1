part of 'atlas.dart';

class SetPostLikeCountVariablesBuilder {
  String id;
  int likes;

  final FirebaseDataConnect _dataConnect;
  SetPostLikeCountVariablesBuilder(this._dataConnect, {required  this.id,required  this.likes,});
  Deserializer<SetPostLikeCountData> dataDeserializer = (dynamic json)  => SetPostLikeCountData.fromJson(jsonDecode(json));
  Serializer<SetPostLikeCountVariables> varsSerializer = (SetPostLikeCountVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<SetPostLikeCountData, SetPostLikeCountVariables>> execute() {
    return ref().execute();
  }

  MutationRef<SetPostLikeCountData, SetPostLikeCountVariables> ref() {
    SetPostLikeCountVariables vars= SetPostLikeCountVariables(id: id,likes: likes,);
    return _dataConnect.mutation("SetPostLikeCount", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class SetPostLikeCountPostUpdate {
  final String id;
  SetPostLikeCountPostUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SetPostLikeCountPostUpdate otherTyped = other as SetPostLikeCountPostUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  SetPostLikeCountPostUpdate({
    required this.id,
  });
}

@immutable
class SetPostLikeCountData {
  final SetPostLikeCountPostUpdate? post_update;
  SetPostLikeCountData.fromJson(dynamic json):
  
  post_update = json['post_update'] == null ? null : SetPostLikeCountPostUpdate.fromJson(json['post_update']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SetPostLikeCountData otherTyped = other as SetPostLikeCountData;
    return post_update == otherTyped.post_update;
    
  }
  @override
  int get hashCode => post_update.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (post_update != null) {
      json['post_update'] = post_update!.toJson();
    }
    return json;
  }

  SetPostLikeCountData({
    this.post_update,
  });
}

@immutable
class SetPostLikeCountVariables {
  final String id;
  final int likes;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  SetPostLikeCountVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']),
  likes = nativeFromJson<int>(json['likes']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SetPostLikeCountVariables otherTyped = other as SetPostLikeCountVariables;
    return id == otherTyped.id && 
    likes == otherTyped.likes;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, likes.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['likes'] = nativeToJson<int>(likes);
    return json;
  }

  SetPostLikeCountVariables({
    required this.id,
    required this.likes,
  });
}

