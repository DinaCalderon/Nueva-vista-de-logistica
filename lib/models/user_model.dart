class ApiUser {
  String ? token;
  String ? status;
  String ? message;
  User   ? user;

  ApiUser({this.token, this.user, this.message});

  ApiUser.fromJson(Map<String, dynamic> json) {
    token = json['token'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['token'] = token;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    data['message'] = message;
    data['status'] = status;
    return data;
  }
}

class User {
  int? id;
  String ? name;
  String ? email;
  String ? emailVerifiedAt;
  String ? twoFactorConfirmedAt;
  String ? currentTeamId;
  String ? profilePhotoPath;
  String ? cedula;
  String ? placa;
  String ? sede;
  String ? rol;
  String ? estado;
  String ? createdAt;
  String ? updatedAt;
  String ? profilePhotoUrl;

  User({
    this.id,
    this.name,
    this.email,
    this.emailVerifiedAt,
    this.twoFactorConfirmedAt,
    this.currentTeamId,
    this.profilePhotoPath,
    this.cedula,
    this.placa,
    this.sede,
    this.rol,
    this.estado,
    this.createdAt,
    this.updatedAt,
    this.profilePhotoUrl
  });

  User.fromJson(Map<String, dynamic> json) {
    id                   = json['id'];
    name                 = json['name'];
    email                = json['email'];
    emailVerifiedAt      = json['email_verified_at'];
    twoFactorConfirmedAt = json['two_factor_confirmed_at'];
    currentTeamId        = json['current_team_id'];
    profilePhotoPath     = json['profile_photo_path'];
    cedula               = json['cedula'];
    placa                = json['placa'];
    sede                 = json['sede'];
    rol                  = json['rol'];
    estado               = json['estado'];
    createdAt            = json['created_at'];
    updatedAt            = json['updated_at'];
    profilePhotoUrl      = json['profile_photo_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id']                      = id;
    data['name']                    = name;
    data['email']                   = email;
    data['email_verified_at']       = emailVerifiedAt;
    data['two_factor_confirmed_at'] = twoFactorConfirmedAt;
    data['current_team_id']         = currentTeamId;
    data['profile_photo_path']      = profilePhotoPath;
    data['cedula']                  = cedula;
    data['placa']                   = placa;
    data['sede']                    = sede;
    data['rol']                     = rol;
    data['estado']                  = estado;
    data['created_at']              = createdAt;
    data['updated_at']              = updatedAt;
    data['profile_photo_url']       = profilePhotoUrl;
    return data;
  }
}