import 'screen.dart';

abstract class NamedBuilder<P> {
  NamedBuilder(this.parameter);

  String get pagePath;
  final P parameter;

  Screen build();
}

abstract class QueryBuilder<P> extends NamedBuilder<P> {
  QueryBuilder(super.parameter);

  Future<Screen> fromQueryBuild(Map<String, dynamic> query);
}

final class PagePath {
  final String path;
  const PagePath(this.path);
}