part of 'atlas.dart';

class FollowUserVariablesBuilder {
  String followerId;
  String followingId;

  final FirebaseDataConnect _dataConnect;
  FollowUserVariablesBuilder(this._dataConnect, {required  this.followerId,required  this.followingId,});
  Deserializer<FollowUserData> dataDeserializer = (dynamic json)  => FollowUserData.fromJson(jsonDecode(json));
  Serializer<FollowUserVariables> varsSerializer = (FollowUserVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<FollowUserData, FollowUserVariables>> execute() {
    return ref().execute();
  }

  MutationRef<FollowUserData, FollowUserVariables> ref() {
    FollowUserVariables vars= FollowUserVariables(followerId: followerId,followingId: followingId,);
    return _dataConnect.mutation("FollowUser", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class FollowUserFollowUpsert {
  final String followerId;
  final String followingId;
  FollowUserFollowUpsert.fromJson(dynamic json):
  
  followerId = nativeFromJson<String>(json['followerId']),
  followingId = nativeFromJson<String>(json['followingId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final FollowUserFollowUpsert otherTyped = other as FollowUserFollowUpsert;
    return followerId == otherTyped.followerId && 
    followingId == otherTyped.followingId;
    
  }
  @override
  int get hashCode => Object.hashAll([followerId.hashCode, followingId.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['followerId'] = nativeToJson<String>(followerId);
    json['followingId'] = nativeToJson<String>(followingId);
    return json;
  }

  FollowUserFollowUpsert({
    required this.followerId,
    required this.followingId,
  });
}

@immutable
class FollowUserData {
  final FollowUserFollowUpsert follow_upsert;
  FollowUserData.fromJson(dynamic json):
  
  follow_upsert = FollowUserFollowUpsert.fromJson(json['follow_upsert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final FollowUserData otherTyped = other as FollowUserData;
    return follow_upsert == otherTyped.follow_upsert;
    
  }
  @override
  int get hashCode => follow_upsert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['follow_upsert'] = follow_upsert.toJson();
    return json;
  }

  FollowUserData({
    required this.follow_upsert,
  });
}

@immutable
class FollowUserVariables {
  final String followerId;
  final String followingId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  FollowUserVariables.fromJson(Map<String, dynamic> json):
  
  followerId = nativeFromJson<String>(json['followerId']),
  followingId = nativeFromJson<String>(json['followingId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final FollowUserVariables otherTyped = other as FollowUserVariables;
    return followerId == otherTyped.followerId && 
    followingId == otherTyped.followingId;
    
  }
  @override
  int get hashCode => Object.hashAll([followerId.hashCode, followingId.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['followerId'] = nativeToJson<String>(followerId);
    json['followingId'] = nativeToJson<String>(followingId);
    return json;
  }

  FollowUserVariables({
    required this.followerId,
    required this.followingId,
  });
}

