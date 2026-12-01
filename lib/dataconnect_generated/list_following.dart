part of 'atlas.dart';

class ListFollowingVariablesBuilder {
  String followerId;

  final FirebaseDataConnect _dataConnect;
  ListFollowingVariablesBuilder(this._dataConnect, {required  this.followerId,});
  Deserializer<ListFollowingData> dataDeserializer = (dynamic json)  => ListFollowingData.fromJson(jsonDecode(json));
  Serializer<ListFollowingVariables> varsSerializer = (ListFollowingVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<ListFollowingData, ListFollowingVariables>> execute() {
    return ref().execute();
  }

  QueryRef<ListFollowingData, ListFollowingVariables> ref() {
    ListFollowingVariables vars= ListFollowingVariables(followerId: followerId,);
    return _dataConnect.query("ListFollowing", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class ListFollowingFollows {
  final ListFollowingFollowsFollowing following;
  ListFollowingFollows.fromJson(dynamic json):
  
  following = ListFollowingFollowsFollowing.fromJson(json['following']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListFollowingFollows otherTyped = other as ListFollowingFollows;
    return following == otherTyped.following;
    
  }
  @override
  int get hashCode => following.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['following'] = following.toJson();
    return json;
  }

  ListFollowingFollows({
    required this.following,
  });
}

@immutable
class ListFollowingFollowsFollowing {
  final String id;
  final String? name;
  final String? username;
  final String? photoUrl;
  ListFollowingFollowsFollowing.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = json['name'] == null ? null : nativeFromJson<String>(json['name']),
  username = json['username'] == null ? null : nativeFromJson<String>(json['username']),
  photoUrl = json['photoUrl'] == null ? null : nativeFromJson<String>(json['photoUrl']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListFollowingFollowsFollowing otherTyped = other as ListFollowingFollowsFollowing;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    username == otherTyped.username && 
    photoUrl == otherTyped.photoUrl;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, username.hashCode, photoUrl.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    if (name != null) {
      json['name'] = nativeToJson<String?>(name);
    }
    if (username != null) {
      json['username'] = nativeToJson<String?>(username);
    }
    if (photoUrl != null) {
      json['photoUrl'] = nativeToJson<String?>(photoUrl);
    }
    return json;
  }

  ListFollowingFollowsFollowing({
    required this.id,
    this.name,
    this.username,
    this.photoUrl,
  });
}

@immutable
class ListFollowingData {
  final List<ListFollowingFollows> follows;
  ListFollowingData.fromJson(dynamic json):
  
  follows = (json['follows'] as List<dynamic>)
        .map((e) => ListFollowingFollows.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListFollowingData otherTyped = other as ListFollowingData;
    return follows == otherTyped.follows;
    
  }
  @override
  int get hashCode => follows.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['follows'] = follows.map((e) => e.toJson()).toList();
    return json;
  }

  ListFollowingData({
    required this.follows,
  });
}

@immutable
class ListFollowingVariables {
  final String followerId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  ListFollowingVariables.fromJson(Map<String, dynamic> json):
  
  followerId = nativeFromJson<String>(json['followerId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListFollowingVariables otherTyped = other as ListFollowingVariables;
    return followerId == otherTyped.followerId;
    
  }
  @override
  int get hashCode => followerId.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['followerId'] = nativeToJson<String>(followerId);
    return json;
  }

  ListFollowingVariables({
    required this.followerId,
  });
}

