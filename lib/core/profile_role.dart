enum ProfileRole { student, parent, teacher }

extension ProfileRoleX on ProfileRole {
  String get title {
    switch (this) {
      case ProfileRole.student:
        return 'Bola';
      case ProfileRole.parent:
        return 'Ota-ona';
      case ProfileRole.teacher:
        return 'O\'qituvchi';
    }
  }

  String get subtitle {
    switch (this) {
      case ProfileRole.student:
        return 'Mashqlar, XP, olimpiada va wallet';
      case ProfileRole.parent:
        return 'Progress monitoring, notifications';
      case ProfileRole.teacher:
        return 'Class, live darslar va hisobotlar';
    }
  }
}
