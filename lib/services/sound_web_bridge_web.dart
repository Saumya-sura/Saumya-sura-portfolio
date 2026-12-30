import 'dart:js_interop';
import 'dart:js_interop_unsafe';

void setPortfolioMuted(bool muted) {
  globalContext.callMethod('setPortfolioMuted'.toJS, muted.toJS);
}

void playPortfolioSound(String type) {
  globalContext.callMethod('playPortfolioSound'.toJS, type.toJS);
}
