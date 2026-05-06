// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserModels {

 String get userId; String get username; String get email; String get displayName; String get profilePic; String? get description; String? get birthday; String? get phone; String? get methodSignUp; String? get role; int? get gender; String? get fcmToken; bool? get isActive; String? get createdAt;
/// Create a copy of UserModels
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserModelsCopyWith<UserModels> get copyWith => _$UserModelsCopyWithImpl<UserModels>(this as UserModels, _$identity);

  /// Serializes this UserModels to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserModels&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.username, username) || other.username == username)&&(identical(other.email, email) || other.email == email)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.profilePic, profilePic) || other.profilePic == profilePic)&&(identical(other.description, description) || other.description == description)&&(identical(other.birthday, birthday) || other.birthday == birthday)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.methodSignUp, methodSignUp) || other.methodSignUp == methodSignUp)&&(identical(other.role, role) || other.role == role)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.fcmToken, fcmToken) || other.fcmToken == fcmToken)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userId,username,email,displayName,profilePic,description,birthday,phone,methodSignUp,role,gender,fcmToken,isActive,createdAt);

@override
String toString() {
  return 'UserModels(userId: $userId, username: $username, email: $email, displayName: $displayName, profilePic: $profilePic, description: $description, birthday: $birthday, phone: $phone, methodSignUp: $methodSignUp, role: $role, gender: $gender, fcmToken: $fcmToken, isActive: $isActive, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $UserModelsCopyWith<$Res>  {
  factory $UserModelsCopyWith(UserModels value, $Res Function(UserModels) _then) = _$UserModelsCopyWithImpl;
@useResult
$Res call({
 String userId, String username, String email, String displayName, String profilePic, String? description, String? birthday, String? phone, String? methodSignUp, String? role, int? gender, String? fcmToken, bool? isActive, String? createdAt
});




}
/// @nodoc
class _$UserModelsCopyWithImpl<$Res>
    implements $UserModelsCopyWith<$Res> {
  _$UserModelsCopyWithImpl(this._self, this._then);

  final UserModels _self;
  final $Res Function(UserModels) _then;

/// Create a copy of UserModels
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? username = null,Object? email = null,Object? displayName = null,Object? profilePic = null,Object? description = freezed,Object? birthday = freezed,Object? phone = freezed,Object? methodSignUp = freezed,Object? role = freezed,Object? gender = freezed,Object? fcmToken = freezed,Object? isActive = freezed,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,profilePic: null == profilePic ? _self.profilePic : profilePic // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,birthday: freezed == birthday ? _self.birthday : birthday // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,methodSignUp: freezed == methodSignUp ? _self.methodSignUp : methodSignUp // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as int?,fcmToken: freezed == fcmToken ? _self.fcmToken : fcmToken // ignore: cast_nullable_to_non_nullable
as String?,isActive: freezed == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserModels].
extension UserModelsPatterns on UserModels {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserModels value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserModels() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserModels value)  $default,){
final _that = this;
switch (_that) {
case _UserModels():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserModels value)?  $default,){
final _that = this;
switch (_that) {
case _UserModels() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String userId,  String username,  String email,  String displayName,  String profilePic,  String? description,  String? birthday,  String? phone,  String? methodSignUp,  String? role,  int? gender,  String? fcmToken,  bool? isActive,  String? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserModels() when $default != null:
return $default(_that.userId,_that.username,_that.email,_that.displayName,_that.profilePic,_that.description,_that.birthday,_that.phone,_that.methodSignUp,_that.role,_that.gender,_that.fcmToken,_that.isActive,_that.createdAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String userId,  String username,  String email,  String displayName,  String profilePic,  String? description,  String? birthday,  String? phone,  String? methodSignUp,  String? role,  int? gender,  String? fcmToken,  bool? isActive,  String? createdAt)  $default,) {final _that = this;
switch (_that) {
case _UserModels():
return $default(_that.userId,_that.username,_that.email,_that.displayName,_that.profilePic,_that.description,_that.birthday,_that.phone,_that.methodSignUp,_that.role,_that.gender,_that.fcmToken,_that.isActive,_that.createdAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String userId,  String username,  String email,  String displayName,  String profilePic,  String? description,  String? birthday,  String? phone,  String? methodSignUp,  String? role,  int? gender,  String? fcmToken,  bool? isActive,  String? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _UserModels() when $default != null:
return $default(_that.userId,_that.username,_that.email,_that.displayName,_that.profilePic,_that.description,_that.birthday,_that.phone,_that.methodSignUp,_that.role,_that.gender,_that.fcmToken,_that.isActive,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserModels implements UserModels {
  const _UserModels({required this.userId, required this.username, required this.email, this.displayName = '', this.profilePic = '', this.description, this.birthday, this.phone, this.methodSignUp, this.role, this.gender, this.fcmToken, this.isActive, this.createdAt});
  factory _UserModels.fromJson(Map<String, dynamic> json) => _$UserModelsFromJson(json);

@override final  String userId;
@override final  String username;
@override final  String email;
@override@JsonKey() final  String displayName;
@override@JsonKey() final  String profilePic;
@override final  String? description;
@override final  String? birthday;
@override final  String? phone;
@override final  String? methodSignUp;
@override final  String? role;
@override final  int? gender;
@override final  String? fcmToken;
@override final  bool? isActive;
@override final  String? createdAt;

/// Create a copy of UserModels
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserModelsCopyWith<_UserModels> get copyWith => __$UserModelsCopyWithImpl<_UserModels>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserModelsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserModels&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.username, username) || other.username == username)&&(identical(other.email, email) || other.email == email)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.profilePic, profilePic) || other.profilePic == profilePic)&&(identical(other.description, description) || other.description == description)&&(identical(other.birthday, birthday) || other.birthday == birthday)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.methodSignUp, methodSignUp) || other.methodSignUp == methodSignUp)&&(identical(other.role, role) || other.role == role)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.fcmToken, fcmToken) || other.fcmToken == fcmToken)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userId,username,email,displayName,profilePic,description,birthday,phone,methodSignUp,role,gender,fcmToken,isActive,createdAt);

@override
String toString() {
  return 'UserModels(userId: $userId, username: $username, email: $email, displayName: $displayName, profilePic: $profilePic, description: $description, birthday: $birthday, phone: $phone, methodSignUp: $methodSignUp, role: $role, gender: $gender, fcmToken: $fcmToken, isActive: $isActive, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$UserModelsCopyWith<$Res> implements $UserModelsCopyWith<$Res> {
  factory _$UserModelsCopyWith(_UserModels value, $Res Function(_UserModels) _then) = __$UserModelsCopyWithImpl;
@override @useResult
$Res call({
 String userId, String username, String email, String displayName, String profilePic, String? description, String? birthday, String? phone, String? methodSignUp, String? role, int? gender, String? fcmToken, bool? isActive, String? createdAt
});




}
/// @nodoc
class __$UserModelsCopyWithImpl<$Res>
    implements _$UserModelsCopyWith<$Res> {
  __$UserModelsCopyWithImpl(this._self, this._then);

  final _UserModels _self;
  final $Res Function(_UserModels) _then;

/// Create a copy of UserModels
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? username = null,Object? email = null,Object? displayName = null,Object? profilePic = null,Object? description = freezed,Object? birthday = freezed,Object? phone = freezed,Object? methodSignUp = freezed,Object? role = freezed,Object? gender = freezed,Object? fcmToken = freezed,Object? isActive = freezed,Object? createdAt = freezed,}) {
  return _then(_UserModels(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,profilePic: null == profilePic ? _self.profilePic : profilePic // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,birthday: freezed == birthday ? _self.birthday : birthday // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,methodSignUp: freezed == methodSignUp ? _self.methodSignUp : methodSignUp // ignore: cast_nullable_to_non_nullable
as String?,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as int?,fcmToken: freezed == fcmToken ? _self.fcmToken : fcmToken // ignore: cast_nullable_to_non_nullable
as String?,isActive: freezed == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
