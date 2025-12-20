class ServerConfiguration {
  static const domainNameServer = 'http://192.168.1.105:8000';
  static String getEssActivity(int id) {
    return '/api/user/getAllActivities_Non_Optional/$id';
  }

  static String getNonEssActivity(int id) {
    return '/api/user/getAllActivitiesOptional/$id';
  }

  static String getActivityDetails(int id) {
    return '/api/user/getActivityDetails/$id';
  }
}
