part of 'atlas.dart';

class ListPostCommentsVariablesBuilder {
  String postId;

  final FirebaseDataConnect _dataConnect;
  ListPostCommentsVariablesBuilder(this._dataConnect, {required  this.postId,});
  Deserializer<ListPostCommentsData> dataDeserializer = (dynamic json)  => ListPostCommentsData.fromJson(jsonDecode(json));
  Serializer<ListPostCommentsVariables> varsSerializer = (ListPostCommentsVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<ListPostCommentsData, ListPostCommentsVariables>> execute() {
    return ref().execute();
  }

  QueryRef<ListPostCommentsData, ListPostCommentsVariables> ref() {
    ListPostCommentsVariables vars= ListPostCommentsVariables(postId: postId,);
    return _dataConnect.query("ListPostComments", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class ListPostCommentsPostComments {
  final String id;
  final String text;
  final Timestamp createdAt;
  final ListPostCommentsPostCommentsUser user;
  ListPostCommentsPostComments.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  text = nativeFromJson<String>(json['text']),
  createdAt = Timestamp.fromJson(json['createdAt']),
  user = ListPostCommentsPostCommentsUser.fromJson(json['user']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListPostCommentsPostComments otherTyped = other as ListPostCommentsPostComments;
    return id == otherTyped.id && 
    text == otherTyped.text && 
    createdAt == otherTyped.createdAt && 
    user == otherTyped.user;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, text.hashCode, createdAt.hashCode, user.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['text'] = nativeToJson<String>(text);
    json['createdAt'] = createdAt.toJson();
    json['user'] = user.toJson();
    return json;
  }

  ListPostCommentsPostComments({
    required this.id,
    required this.text,
    required this.createdAt,
    required this.user,
  });
}

@immutable
class ListPostCommentsPostCommentsUser {
  final String id;
  final String? name;
  final String? username;
  final String? photoUrl;
  ListPostCommentsPostCommentsUser.fromJson(dynamic json):
  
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

    final ListPostCommentsPostCommentsUser otherTyped = other as ListPostCommentsPostCommentsUser;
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

  ListPostCommentsPostCommentsUser({
    required this.id,
    this.name,
    this.username,
    this.photoUrl,
  });
}

@immutable
class ListPostCommentsData {
  final List<ListPostCommentsPostComments> postComments;
  ListPostCommentsData.fromJson(dynamic json):
  
  postComments = (json['postComments'] as List<dynamic>)
        .map((e) => ListPostCommentsPostComments.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListPostCommentsData otherTyped = other as ListPostCommentsData;
    return postComments == otherTyped.postComments;
    
  }
  @override
  int get hashCode => postComments.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['postComments'] = postComments.map((e) => e.toJson()).toList();
    return json;
  }

  ListPostCommentsData({
    required this.postComments,
  });
}

@immutable
class ListPostCommentsVariables {
  final String postId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  ListPostCommentsVariables.fromJson(Map<String, dynamic> json):
  
  postId = nativeFromJson<String>(json['postId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListPostCommentsVariables otherTyped = other as ListPostCommentsVariables;
    return postId == otherTyped.postId;
    
  }
  @override
  int get hashCode => postId.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['postId'] = nativeToJson<String>(postId);
    return json;
  }

  ListPostCommentsVariables({
    required this.postId,
  });
}

