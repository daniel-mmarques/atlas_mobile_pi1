part of 'atlas.dart';

class ListPostsByAuthorsVariablesBuilder {
  List<String> userIds;
  Optional<int> _limit = Optional.optional(nativeFromJson, nativeToJson);
  String viewerId;

  final FirebaseDataConnect _dataConnect;  ListPostsByAuthorsVariablesBuilder limit(int? t) {
   _limit.value = t;
   return this;
  }

  ListPostsByAuthorsVariablesBuilder(this._dataConnect, {required  this.userIds,required  this.viewerId,});
  Deserializer<ListPostsByAuthorsData> dataDeserializer = (dynamic json)  => ListPostsByAuthorsData.fromJson(jsonDecode(json));
  Serializer<ListPostsByAuthorsVariables> varsSerializer = (ListPostsByAuthorsVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<ListPostsByAuthorsData, ListPostsByAuthorsVariables>> execute() {
    return ref().execute();
  }

  QueryRef<ListPostsByAuthorsData, ListPostsByAuthorsVariables> ref() {
    ListPostsByAuthorsVariables vars= ListPostsByAuthorsVariables(userIds: userIds,limit: _limit,viewerId: viewerId,);
    return _dataConnect.query("ListPostsByAuthors", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class ListPostsByAuthorsPosts {
  final String id;
  final ListPostsByAuthorsPostsUser user;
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
  final List<ListPostsByAuthorsPostsLikedByViewer> likedByViewer;
  final List<ListPostsByAuthorsPostsRecentLikes> recentLikes;
  final List<ListPostsByAuthorsPostsLatestComment> latestComment;
  ListPostsByAuthorsPosts.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  user = ListPostsByAuthorsPostsUser.fromJson(json['user']),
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
        .map((e) => ListPostsByAuthorsPostsLikedByViewer.fromJson(e))
        .toList(),
  recentLikes = (json['recentLikes'] as List<dynamic>)
        .map((e) => ListPostsByAuthorsPostsRecentLikes.fromJson(e))
        .toList(),
  latestComment = (json['latestComment'] as List<dynamic>)
        .map((e) => ListPostsByAuthorsPostsLatestComment.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListPostsByAuthorsPosts otherTyped = other as ListPostsByAuthorsPosts;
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

  ListPostsByAuthorsPosts({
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
class ListPostsByAuthorsPostsUser {
  final String id;
  final String? name;
  final String? username;
  final String? photoUrl;
  ListPostsByAuthorsPostsUser.fromJson(dynamic json):
  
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

    final ListPostsByAuthorsPostsUser otherTyped = other as ListPostsByAuthorsPostsUser;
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

  ListPostsByAuthorsPostsUser({
    required this.id,
    this.name,
    this.username,
    this.photoUrl,
  });
}

@immutable
class ListPostsByAuthorsPostsLikedByViewer {
  final ListPostsByAuthorsPostsLikedByViewerUser user;
  ListPostsByAuthorsPostsLikedByViewer.fromJson(dynamic json):
  
  user = ListPostsByAuthorsPostsLikedByViewerUser.fromJson(json['user']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListPostsByAuthorsPostsLikedByViewer otherTyped = other as ListPostsByAuthorsPostsLikedByViewer;
    return user == otherTyped.user;
    
  }
  @override
  int get hashCode => user.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['user'] = user.toJson();
    return json;
  }

  ListPostsByAuthorsPostsLikedByViewer({
    required this.user,
  });
}

@immutable
class ListPostsByAuthorsPostsLikedByViewerUser {
  final String id;
  ListPostsByAuthorsPostsLikedByViewerUser.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListPostsByAuthorsPostsLikedByViewerUser otherTyped = other as ListPostsByAuthorsPostsLikedByViewerUser;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  ListPostsByAuthorsPostsLikedByViewerUser({
    required this.id,
  });
}

@immutable
class ListPostsByAuthorsPostsRecentLikes {
  final ListPostsByAuthorsPostsRecentLikesUser user;
  ListPostsByAuthorsPostsRecentLikes.fromJson(dynamic json):
  
  user = ListPostsByAuthorsPostsRecentLikesUser.fromJson(json['user']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListPostsByAuthorsPostsRecentLikes otherTyped = other as ListPostsByAuthorsPostsRecentLikes;
    return user == otherTyped.user;
    
  }
  @override
  int get hashCode => user.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['user'] = user.toJson();
    return json;
  }

  ListPostsByAuthorsPostsRecentLikes({
    required this.user,
  });
}

@immutable
class ListPostsByAuthorsPostsRecentLikesUser {
  final String id;
  final String? name;
  final String? username;
  final String? photoUrl;
  ListPostsByAuthorsPostsRecentLikesUser.fromJson(dynamic json):
  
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

    final ListPostsByAuthorsPostsRecentLikesUser otherTyped = other as ListPostsByAuthorsPostsRecentLikesUser;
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

  ListPostsByAuthorsPostsRecentLikesUser({
    required this.id,
    this.name,
    this.username,
    this.photoUrl,
  });
}

@immutable
class ListPostsByAuthorsPostsLatestComment {
  final String text;
  final Timestamp createdAt;
  final ListPostsByAuthorsPostsLatestCommentUser user;
  ListPostsByAuthorsPostsLatestComment.fromJson(dynamic json):
  
  text = nativeFromJson<String>(json['text']),
  createdAt = Timestamp.fromJson(json['createdAt']),
  user = ListPostsByAuthorsPostsLatestCommentUser.fromJson(json['user']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListPostsByAuthorsPostsLatestComment otherTyped = other as ListPostsByAuthorsPostsLatestComment;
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

  ListPostsByAuthorsPostsLatestComment({
    required this.text,
    required this.createdAt,
    required this.user,
  });
}

@immutable
class ListPostsByAuthorsPostsLatestCommentUser {
  final String id;
  final String? name;
  final String? username;
  final String? photoUrl;
  ListPostsByAuthorsPostsLatestCommentUser.fromJson(dynamic json):
  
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

    final ListPostsByAuthorsPostsLatestCommentUser otherTyped = other as ListPostsByAuthorsPostsLatestCommentUser;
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

  ListPostsByAuthorsPostsLatestCommentUser({
    required this.id,
    this.name,
    this.username,
    this.photoUrl,
  });
}

@immutable
class ListPostsByAuthorsData {
  final List<ListPostsByAuthorsPosts> posts;
  ListPostsByAuthorsData.fromJson(dynamic json):
  
  posts = (json['posts'] as List<dynamic>)
        .map((e) => ListPostsByAuthorsPosts.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListPostsByAuthorsData otherTyped = other as ListPostsByAuthorsData;
    return posts == otherTyped.posts;
    
  }
  @override
  int get hashCode => posts.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['posts'] = posts.map((e) => e.toJson()).toList();
    return json;
  }

  ListPostsByAuthorsData({
    required this.posts,
  });
}

@immutable
class ListPostsByAuthorsVariables {
  final List<String> userIds;
  late final Optional<int>limit;
  final String viewerId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  ListPostsByAuthorsVariables.fromJson(Map<String, dynamic> json):
  
  userIds = (json['userIds'] as List<dynamic>)
        .map((e) => nativeFromJson<String>(e))
        .toList(),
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

    final ListPostsByAuthorsVariables otherTyped = other as ListPostsByAuthorsVariables;
    return userIds == otherTyped.userIds && 
    limit == otherTyped.limit && 
    viewerId == otherTyped.viewerId;
    
  }
  @override
  int get hashCode => Object.hashAll([userIds.hashCode, limit.hashCode, viewerId.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['userIds'] = userIds.map((e) => nativeToJson<String>(e)).toList();
    if(limit.state == OptionalState.set) {
      json['limit'] = limit.toJson();
    }
    json['viewerId'] = nativeToJson<String>(viewerId);
    return json;
  }

  ListPostsByAuthorsVariables({
    required this.userIds,
    required this.limit,
    required this.viewerId,
  });
}

