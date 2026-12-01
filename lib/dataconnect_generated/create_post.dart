part of 'atlas.dart';

class CreatePostVariablesBuilder {
  String userId;
  String caption;
  String workoutName;
  List<String> imageUrls;
  int volume;
  int durationSeconds;
  bool isPublic;

  final FirebaseDataConnect _dataConnect;
  CreatePostVariablesBuilder(this._dataConnect, {required  this.userId,required  this.caption,required  this.workoutName,required  this.imageUrls,required  this.volume,required  this.durationSeconds,required  this.isPublic,});
  Deserializer<CreatePostData> dataDeserializer = (dynamic json)  => CreatePostData.fromJson(jsonDecode(json));
  Serializer<CreatePostVariables> varsSerializer = (CreatePostVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<CreatePostData, CreatePostVariables>> execute() {
    return ref().execute();
  }

  MutationRef<CreatePostData, CreatePostVariables> ref() {
    CreatePostVariables vars= CreatePostVariables(userId: userId,caption: caption,workoutName: workoutName,imageUrls: imageUrls,volume: volume,durationSeconds: durationSeconds,isPublic: isPublic,);
    return _dataConnect.mutation("CreatePost", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class CreatePostPostInsert {
  final String id;
  CreatePostPostInsert.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreatePostPostInsert otherTyped = other as CreatePostPostInsert;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  CreatePostPostInsert({
    required this.id,
  });
}

@immutable
class CreatePostData {
  final CreatePostPostInsert post_insert;
  CreatePostData.fromJson(dynamic json):
  
  post_insert = CreatePostPostInsert.fromJson(json['post_insert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreatePostData otherTyped = other as CreatePostData;
    return post_insert == otherTyped.post_insert;
    
  }
  @override
  int get hashCode => post_insert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['post_insert'] = post_insert.toJson();
    return json;
  }

  CreatePostData({
    required this.post_insert,
  });
}

@immutable
class CreatePostVariables {
  final String userId;
  final String caption;
  final String workoutName;
  final List<String> imageUrls;
  final int volume;
  final int durationSeconds;
  final bool isPublic;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  CreatePostVariables.fromJson(Map<String, dynamic> json):
  
  userId = nativeFromJson<String>(json['userId']),
  caption = nativeFromJson<String>(json['caption']),
  workoutName = nativeFromJson<String>(json['workoutName']),
  imageUrls = (json['imageUrls'] as List<dynamic>)
        .map((e) => nativeFromJson<String>(e))
        .toList(),
  volume = nativeFromJson<int>(json['volume']),
  durationSeconds = nativeFromJson<int>(json['durationSeconds']),
  isPublic = nativeFromJson<bool>(json['isPublic']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CreatePostVariables otherTyped = other as CreatePostVariables;
    return userId == otherTyped.userId && 
    caption == otherTyped.caption && 
    workoutName == otherTyped.workoutName && 
    imageUrls == otherTyped.imageUrls && 
    volume == otherTyped.volume && 
    durationSeconds == otherTyped.durationSeconds && 
    isPublic == otherTyped.isPublic;
    
  }
  @override
  int get hashCode => Object.hashAll([userId.hashCode, caption.hashCode, workoutName.hashCode, imageUrls.hashCode, volume.hashCode, durationSeconds.hashCode, isPublic.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['userId'] = nativeToJson<String>(userId);
    json['caption'] = nativeToJson<String>(caption);
    json['workoutName'] = nativeToJson<String>(workoutName);
    json['imageUrls'] = imageUrls.map((e) => nativeToJson<String>(e)).toList();
    json['volume'] = nativeToJson<int>(volume);
    json['durationSeconds'] = nativeToJson<int>(durationSeconds);
    json['isPublic'] = nativeToJson<bool>(isPublic);
    return json;
  }

  CreatePostVariables({
    required this.userId,
    required this.caption,
    required this.workoutName,
    required this.imageUrls,
    required this.volume,
    required this.durationSeconds,
    required this.isPublic,
  });
}

