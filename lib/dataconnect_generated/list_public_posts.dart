part of 'atlas.dart';

class ListPublicPostsVariablesBuilder {
  Optional<int> _limit = Optional.optional(nativeFromJson, nativeToJson);
  String viewerId;

  final FirebaseDataConnect _dataConnect;
  ListPublicPostsVariablesBuilder limit(int? t) {
   _limit.value = t;
   return this;
  }

  ListPublicPostsVariablesBuilder(this._dataConnect, {required  this.viewerId,});
  Deserializer<ListPublicPostsData> dataDeserializer = (dynamic json)  => ListPublicPostsData.fromJson(jsonDecode(json));
  Serializer<ListPublicPostsVariables> varsSerializer = (ListPublicPostsVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<ListPublicPostsData, ListPublicPostsVariables>> execute() {
    return ref().execute();
  }

  QueryRef<ListPublicPostsData, ListPublicPostsVariables> ref() {
    ListPublicPostsVariables vars= ListPublicPostsVariables(limit: _limit,viewerId: viewerId,);
    return _dataConnect.query("ListPublicPosts", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class ListPublicPostsPosts {
  final String id;
  final ListPublicPostsPostsUser user;
  final String caption;
  final String workoutName;
  final String imageUrl;
  final List<String>? imageUrls;
  final int likes;
  final int comments;
  final int volume;
  final int durationSeconds;
  final bool isPublic;
  final Timestamp createdAt;
  final List<ListPublicPostsPostsLikedByViewer> likedByViewer;
  final List<ListPublicPostsPostsRecentLikes> recentLikes;
  final List<ListPublicPostsPostsLatestComment> latestComment;
  ListPublicPostsPosts.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  user = ListPublicPostsPostsUser.fromJson(json['user']),
  caption = nativeFromJson<String>(json['caption']),
  workoutName = nativeFromJson<String>(json['workoutName']),
  imageUrl = nativeFromJson<String>(json['imageUrl']),
  imageUrls = json['imageUrls'] == null ? null : (json['imageUrls'] as List<dynamic>)
        .map((e) => nativeFromJson<String>(e))
        .toList(),
  likes = nativeFromJson<int>(json['likes']),
  comments = nativeFromJson<int>(json['comments']),
  volume = nativeFromJson<int>(json['volume']),
  durationSeconds = nativeFromJson<int>(json['durationSeconds']),
  isPublic = nativeFromJson<bool>(json['isPublic']),
  createdAt = Timestamp.fromJson(json['createdAt']),
  likedByViewer = (json['likedByViewer'] as List<dynamic>)
        .map((e) => ListPublicPostsPostsLikedByViewer.fromJson(e))
        .toList(),
  recentLikes = (json['recentLikes'] as List<dynamic>)
        .map((e) => ListPublicPostsPostsRecentLikes.fromJson(e))
        .toList(),
  latestComment = (json['latestComment'] as List<dynamic>)
        .map((e) => ListPublicPostsPostsLatestComment.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListPublicPostsPosts otherTyped = other as ListPublicPostsPosts;
    return id == otherTyped.id && 
    user == otherTyped.user && 
    caption == otherTyped.caption && 
    workoutName == otherTyped.workoutName && 
    imageUrl == otherTyped.imageUrl && 
    imageUrls == otherTyped.imageUrls && 
    likes == otherTyped.likes && 
    comments == otherTyped.comments && 
    volume == otherTyped.volume && 
    durationSeconds == otherTyped.durationSeconds && 
    isPublic == otherTyped.isPublic && 
    createdAt == otherTyped.createdAt && 
    likedByViewer == otherTyped.likedByViewer && 
    recentLikes == otherTyped.recentLikes && 
    latestComment == otherTyped.latestComment;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, user.hashCode, caption.hashCode, workoutName.hashCode, imageUrl.hashCode, imageUrls.hashCode, likes.hashCode, comments.hashCode, volume.hashCode, durationSeconds.hashCode, isPublic.hashCode, createdAt.hashCode, likedByViewer.hashCode, recentLikes.hashCode, latestComment.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['user'] = user.toJson();
    json['caption'] = nativeToJson<String>(caption);
    json['workoutName'] = nativeToJson<String>(workoutName);
    json['imageUrl'] = nativeToJson<String>(imageUrl);
    if (imageUrls != null) {
      json['imageUrls'] = imageUrls?.map((e) => nativeToJson<String>(e)).toList();
    }
    json['likes'] = nativeToJson<int>(likes);
    json['comments'] = nativeToJson<int>(comments);
    json['volume'] = nativeToJson<int>(volume);
    json['durationSeconds'] = nativeToJson<int>(durationSeconds);
    json['isPublic'] = nativeToJson<bool>(isPublic);
    json['createdAt'] = createdAt.toJson();
    json['likedByViewer'] = likedByViewer.map((e) => e.toJson()).toList();
    json['recentLikes'] = recentLikes.map((e) => e.toJson()).toList();
    json['latestComment'] = latestComment.map((e) => e.toJson()).toList();
    return json;
  }

  ListPublicPostsPosts({
    required this.id,
    required this.user,
    required this.caption,
    required this.workoutName,
    required this.imageUrl,
    this.imageUrls,
    required this.likes,
    required this.comments,
    required this.volume,
    required this.durationSeconds,
    required this.isPublic,
    required this.createdAt,
    required this.likedByViewer,
    required this.recentLikes,
    required this.latestComment,
  });
}

@immutable
class ListPublicPostsPostsUser {
  final String id;
  final String? name;
  final String? username;
  final String? photoUrl;
  ListPublicPostsPostsUser.fromJson(dynamic json):
  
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

    final ListPublicPostsPostsUser otherTyped = other as ListPublicPostsPostsUser;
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

  ListPublicPostsPostsUser({
    required this.id,
    this.name,
    this.username,
    this.photoUrl,
  });
}

@immutable
class ListPublicPostsPostsLikedByViewer {
  final ListPublicPostsPostsLikedByViewerUser user;
  ListPublicPostsPostsLikedByViewer.fromJson(dynamic json):
  
  user = ListPublicPostsPostsLikedByViewerUser.fromJson(json['user']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListPublicPostsPostsLikedByViewer otherTyped = other as ListPublicPostsPostsLikedByViewer;
    return user == otherTyped.user;
    
  }
  @override
  int get hashCode => user.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['user'] = user.toJson();
    return json;
  }

  ListPublicPostsPostsLikedByViewer({
    required this.user,
  });
}

@immutable
class ListPublicPostsPostsLikedByViewerUser {
  final String id;
  ListPublicPostsPostsLikedByViewerUser.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListPublicPostsPostsLikedByViewerUser otherTyped = other as ListPublicPostsPostsLikedByViewerUser;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  ListPublicPostsPostsLikedByViewerUser({
    required this.id,
  });
}

@immutable
class ListPublicPostsPostsRecentLikes {
  final ListPublicPostsPostsRecentLikesUser user;
  ListPublicPostsPostsRecentLikes.fromJson(dynamic json):
  
  user = ListPublicPostsPostsRecentLikesUser.fromJson(json['user']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListPublicPostsPostsRecentLikes otherTyped = other as ListPublicPostsPostsRecentLikes;
    return user == otherTyped.user;
    
  }
  @override
  int get hashCode => user.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['user'] = user.toJson();
    return json;
  }

  ListPublicPostsPostsRecentLikes({
    required this.user,
  });
}

@immutable
class ListPublicPostsPostsRecentLikesUser {
  final String id;
  final String? name;
  final String? username;
  final String? photoUrl;
  ListPublicPostsPostsRecentLikesUser.fromJson(dynamic json):
  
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

    final ListPublicPostsPostsRecentLikesUser otherTyped = other as ListPublicPostsPostsRecentLikesUser;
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

  ListPublicPostsPostsRecentLikesUser({
    required this.id,
    this.name,
    this.username,
    this.photoUrl,
  });
}

@immutable
class ListPublicPostsPostsLatestComment {
  final String text;
  final Timestamp createdAt;
  final ListPublicPostsPostsLatestCommentUser user;
  ListPublicPostsPostsLatestComment.fromJson(dynamic json):
  
  text = nativeFromJson<String>(json['text']),
  createdAt = Timestamp.fromJson(json['createdAt']),
  user = ListPublicPostsPostsLatestCommentUser.fromJson(json['user']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListPublicPostsPostsLatestComment otherTyped = other as ListPublicPostsPostsLatestComment;
    return text == otherTyped.text && 
    createdAt == otherTyped.createdAt && 
    user == otherTyped.user;
    
  }
  @override
  int get hashCode => Object.hashAll([text.hashCode, createdAt.hashCode, user.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['text'] = nativeToJson<String>(text);
    json['createdAt'] = createdAt.toJson();
    json['user'] = user.toJson();
    return json;
  }

  ListPublicPostsPostsLatestComment({
    required this.text,
    required this.createdAt,
    required this.user,
  });
}

@immutable
class ListPublicPostsPostsLatestCommentUser {
  final String id;
  final String? name;
  final String? username;
  final String? photoUrl;
  ListPublicPostsPostsLatestCommentUser.fromJson(dynamic json):
  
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

    final ListPublicPostsPostsLatestCommentUser otherTyped = other as ListPublicPostsPostsLatestCommentUser;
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

  ListPublicPostsPostsLatestCommentUser({
    required this.id,
    this.name,
    this.username,
    this.photoUrl,
  });
}

@immutable
class ListPublicPostsData {
  final List<ListPublicPostsPosts> posts;
  ListPublicPostsData.fromJson(dynamic json):
  
  posts = (json['posts'] as List<dynamic>)
        .map((e) => ListPublicPostsPosts.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListPublicPostsData otherTyped = other as ListPublicPostsData;
    return posts == otherTyped.posts;
    
  }
  @override
  int get hashCode => posts.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['posts'] = posts.map((e) => e.toJson()).toList();
    return json;
  }

  ListPublicPostsData({
    required this.posts,
  });
}

@immutable
class ListPublicPostsVariables {
  late final Optional<int>limit;
  final String viewerId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  ListPublicPostsVariables.fromJson(Map<String, dynamic> json):
  
  viewerId = nativeFromJson<String>(json['viewerId']) {
  
  
    limit = Optional.optional(nativeFromJson, nativeToJson);
    limit.value = json['limit'] == null ? null : nativeFromJson<int>(json['limit']);
  
  
  }
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListPublicPostsVariables otherTyped = other as ListPublicPostsVariables;
    return limit == otherTyped.limit && 
    viewerId == otherTyped.viewerId;
    
  }
  @override
  int get hashCode => Object.hashAll([limit.hashCode, viewerId.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if(limit.state == OptionalState.set) {
      json['limit'] = limit.toJson();
    }
    json['viewerId'] = nativeToJson<String>(viewerId);
    return json;
  }

  ListPublicPostsVariables({
    required this.limit,
    required this.viewerId,
  });
}

