class RoutePaths {
  RoutePaths._();

  static const splash = '/';
  static const login = '/login';
  static const schemeList = '/schemes';
  static const schemeDetail = '/schemes/:schemeCode';

  static String schemeDetailPath(int schemeCode) => '/schemes/$schemeCode';
}
