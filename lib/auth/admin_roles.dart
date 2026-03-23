class AdminRole {
  static const String superAdmin = 'super_admin';
  static const String manager = 'manager';
  static const String operator = 'operator';
  static const String viewer = 'viewer';
}

class AdminPermissions {
  static const List<String> superAdminPermissions = [
    'read_users',
    'write_users',
    'read_riders',
    'write_riders',
    'read_orders',
    'write_orders',
    'read_customers',
    'write_customers',
    'read_payments',
    'write_payments',
    'read_documents',
    'write_documents',
    'read_reports',
    'write_reports',
    'manage_settings',
  ];

  static const List<String> managerPermissions = [
    'read_users',
    'read_riders',
    'read_orders',
    'write_orders',
    'read_customers',
    'read_payments',
    'read_documents',
    'read_reports',
  ];

  static const List<String> operatorPermissions = [
    'read_riders',
    'read_orders',
    'write_orders',
    'read_customers',
    'read_payments',
  ];

  static const List<String> viewerPermissions = [
    'read_riders',
    'read_orders',
    'read_customers',
    'read_payments',
    'read_reports',
  ];
}

class AdminRoleHelper {
  static List<String> getPermissions(String role) {
    switch (role) {
      case AdminRole.superAdmin:
        return AdminPermissions.superAdminPermissions;
      case AdminRole.manager:
        return AdminPermissions.managerPermissions;
      case AdminRole.operator:
        return AdminPermissions.operatorPermissions;
      case AdminRole.viewer:
        return AdminPermissions.viewerPermissions;
      default:
        return [];
    }
  }

  static bool hasPermission(String role, String permission) {
    final permissions = getPermissions(role);
    return permissions.contains(permission);
  }

  static bool canReadRiders(String role) {
    return hasPermission(role, 'read_riders');
  }

  static bool canWriteRiders(String role) {
    return hasPermission(role, 'write_riders');
  }

  static bool canReadOrders(String role) {
    return hasPermission(role, 'read_orders');
  }

  static bool canWriteOrders(String role) {
    return hasPermission(role, 'write_orders');
  }

  static bool canReadCustomers(String role) {
    return hasPermission(role, 'read_customers');
  }

  static bool canReadPayments(String role) {
    return hasPermission(role, 'read_payments');
  }

  static bool canManageDocuments(String role) {
    return hasPermission(role, 'write_documents');
  }

  static bool canViewReports(String role) {
    return hasPermission(role, 'read_reports');
  }
}