import 'router.dart';

abstract class Controller {

}

mixin HasRouter<R extends Router> {
  R get router;
}

abstract class SteelController<R extends Router, Logic> implements Controller {

}