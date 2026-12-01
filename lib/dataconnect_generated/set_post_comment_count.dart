part of 'atlas.dart';

class SetPostCommentCountVariablesBuilder {
  String id;
  int comments;

  final FirebaseDataConnect _dataConnect;
  SetPostCommentCountVariablesBuilder(this._dataConnect, {required  this.id,required  this.comments,});
  Deserializer<SetPostCommentCountData> dataDeserializer = (dynamic json)  => SetPostCommentCountData.fromJson(jsonDecode(json));
  Serializer<SetPostCommentCountVariables> varsSerializer = (SetPostCommentCountVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<SetPostCommentCountData, SetPostCommentCountVariables>> execute() {
    return ref().execute();
  }

  MutationRef<SetPostCommentCountData, SetPostCommentCountVariables> ref() {
    SetPostCommentCountVariables vars= SetPostCommentCountVariables(id: id,comments: comments,);
    return _dataConnect.mutation("SetPostCommentCount", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class SetPostCommentCountPostUpdate {
  final String id;
  SetPostCommentCountPostUpdate.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SetPostCommentCountPostUpdate otherTyped = other as SetPostCommentCountPostUpdate;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  SetPostCommentCountPostUpdate({
    required this.id,
  });
}

@immutable
class SetPostCommentCountData {
  final SetPostCommentCountPostUpdate? post_update;
  SetPostCommentCountData.fromJson(dynamic json):
  
  post_update = json['post_update'] == null ? null : SetPostCommentCountPostUpdate.fromJson(json['post_update']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SetPostCommentCountData otherTyped = other as SetPostCommentCountData;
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

  SetPostCommentCountData({
    this.post_update,
  });
}

@immutable
class SetPostCommentCountVariables {
  final String id;
  final int comments;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  SetPostCommentCountVariables.fromJson(Map<String, dynamic> json):
  
  id = nativeFromJson<String>(json['id']),
  comments = nativeFromJson<int>(json['comments']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SetPostCommentCountVariables otherTyped = other as SetPostCommentCountVariables;
    return id == otherTyped.id && 
    comments == otherTyped.comments;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, comments.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['comments'] = nativeToJson<int>(comments);
    return json;
  }

  SetPostCommentCountVariables({
    required this.id,
    required this.comments,
  });
}

